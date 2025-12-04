import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/token_manager.dart';
import 'package:educheck_web/src/domain/repositories/login_repository.dart';
import 'package:educheck_web/src/presentation/services/navigation_service.dart';

class TokenInterceptor extends Interceptor {
  final TokenManager tokenManager;
  final LoginRepository loginRepository;
  final NavigationService navigationService;

  bool _isRefreshing = false;
  final List<({DioException error, ErrorInterceptorHandler handler})> _pendingRequests = [];

  TokenInterceptor(this.tokenManager, this.loginRepository, this.navigationService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await tokenManager.getToken('access_token');
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Skip non-auth errors and login/refresh endpoints
    if (err.response?.statusCode != 401 || 
        err.requestOptions.path.contains('login') || 
        err.requestOptions.path.contains('refresh')) {
      return super.onError(err, handler);
    }

    // 1. Original request failed - ignore error, no notification (but logging remains)
    print('Original request failed with 401 - starting token refresh flow');

    // If already refreshing, queue this request
    if (_isRefreshing) {
      _pendingRequests.add((error: err, handler: handler));
      return;
    }

    _isRefreshing = true;
    _pendingRequests.add((error: err, handler: handler));

    try {
      // 2. Refresh token
      print('Starting token refresh...');
      final refreshResult = await loginRepository.refreshAccessToken();

      if (refreshResult.success == true) {
        // 2.1 Refresh successful - continue retrying original requests
        print('Token refresh successful - retrying pending requests');
        
        final newToken = await tokenManager.getToken('access_token');
        if (newToken == null) {
          throw Exception('Token is null after successful refresh');
        }

        // Process all pending requests
        for (final pendingRequest in _pendingRequests) {
          await _retryRequest(pendingRequest.error, pendingRequest.handler, newToken);
        }
        
        _pendingRequests.clear();
      } else {
        // 2.2 Refresh failed - boot user to login and stop all requests
        print('Token refresh failed - logging out user');
        await tokenManager.clearAllTokens();
        _triggerLogout();
        
        // Reject all pending requests with silent auth error
        for (final pendingRequest in _pendingRequests) {
          pendingRequest.handler.reject(
            DioException(
              requestOptions: pendingRequest.error.requestOptions,
              error: "silent_auth_error",
              type: DioExceptionType.cancel,
            )
          );
        }
        
        _pendingRequests.clear();
      }
    } catch (e) {
      // Refresh process failed - boot user to login
      print('Token refresh process failed with error: $e');
      await tokenManager.clearAllTokens();
      _triggerLogout();
      
      // Reject all pending requests
      for (final pendingRequest in _pendingRequests) {
        pendingRequest.handler.reject(
          DioException(
            requestOptions: pendingRequest.error.requestOptions,
            error: "silent_auth_error",
            type: DioExceptionType.cancel,
          )
        );
      }
      
      _pendingRequests.clear();
    } finally {
      _isRefreshing = false;
    }
  }

  // 3. Retry original request with new token (shows up in log)
  Future<void> _retryRequest(
    DioException originalError, 
    ErrorInterceptorHandler handler, 
    String newToken
  ) async {
    try {
      // Construct full URL properly
      final baseUrl = originalError.requestOptions.baseUrl;
      final path = originalError.requestOptions.path;

      // Create retry request with new token
      final options = Options(
        method: originalError.requestOptions.method,
        headers: {
          ...originalError.requestOptions.headers,
          'Authorization': 'Bearer $newToken'
        },
        responseType: originalError.requestOptions.responseType,
        contentType: originalError.requestOptions.contentType,
      );

      // Create a new Dio instance with logging but without TokenInterceptor to avoid loops
      final retryDio = Dio();
      retryDio.options.baseUrl = baseUrl;
      
      // Add logging interceptor to see retry requests in logs
      retryDio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false,
        logPrint: (object) => print(object), // Ensure logs show up
      ));

      print('Retrying request to: $path');
      
      // 3. Retry the original request with new token
      final response = await retryDio.request(
        path, // Use relative path since we set baseUrl
        data: originalError.requestOptions.data,
        queryParameters: originalError.requestOptions.queryParameters,
        options: options,
      );

      print('Retry successful: ${response.statusCode}');
      
      // 4. Retry request data is treated the same as original request data
      handler.resolve(response);
      
    } catch (retryError) {
      print('Error retrying request after token refresh: $retryError');
      
      // If retry error is a DioException, pass it through as-is
      if (retryError is DioException) {
        // This preserves the actual API response (like "wrong password")
        handler.reject(retryError);
      } else {
        // Only create a new exception for non-Dio errors
        handler.reject(DioException(
          requestOptions: originalError.requestOptions,
          error: retryError.toString(),
          type: DioExceptionType.unknown,
        ));
      }
    }
  }

  void _triggerLogout() {
    navigationService.navigateToLoginPage();
  }
}