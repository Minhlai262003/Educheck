import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/login_model.dart';
import 'package:retrofit/retrofit.dart';

part 'login_remote.g.dart'; // Retrofit will generate this file

@RestApi()
abstract class LoginRemote {
  factory LoginRemote(Dio dio) =>
      _LoginRemote(dio, baseUrl: Environment.baseUrl);

  @POST("login")
  Future<BaseResponse<LoginModel>> login(
    @Body() Map<String, dynamic> body,
    @Query("platform") int platform,
  );

  @POST("refresh-token") // Add refresh token endpoint
  Future<BaseResponse<LoginModel>> refreshToken(
    @Body() Map<String, dynamic> body,
  );

  @POST("logout") // Add logout endpoint
  Future<BaseResponse<void>> logout();
}
