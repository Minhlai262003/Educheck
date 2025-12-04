import 'package:educheck_web/src/domain/usecases/login/login_usecase.dart';
import 'package:rxdart/rxdart.dart';

class LoginBloc {
  final LoginUseCase _loginUseCase;

  LoginBloc(this._loginUseCase);

  // BehaviorSubjects for managing state
  final _loginStateSubject = BehaviorSubject<LoginState>.seeded(LoginInitial());
  Stream<LoginState> get loginStateStream => _loginStateSubject.stream;

  // Perform login
  Future<void> login(String email, String password, int platform) async {
    try {
      final result = await _loginUseCase.execute(email, password, platform);
      if (result.success == true && result.data != null) {
        final role = result.data!.user.role;
        
        if (role == 0) {
          _loginStateSubject.add(LoginSuccessAdmin());
        } else if (role == 1) {
          _loginStateSubject.add(LoginSuccessTeacher());
        } 
        // else if (role == 2) {
        //   _loginStateSubject.add(LoginSuccessStudent());
        // } 
        else {
          // Handle unknown roles
          _loginStateSubject.add(LoginFailure('Unknown user role: $role'));
        }
      } else {
        _loginStateSubject.add(LoginFailure(result.message ?? 'Login failed'));
      }
    } catch (e) {
      _loginStateSubject.add(LoginFailure('An error occurred: $e'));
    }
  }
  
  void reset() {
    _loginStateSubject.add(LoginInitial());
  }

  // Dispose streams
  void dispose() {
    _loginStateSubject.close();
  }
}

// Login states
abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginSuccessAdmin extends LoginState {}

class LoginSuccessTeacher extends LoginState {}

// class LoginSuccessStudent extends LoginState {}

class LoginFailure extends LoginState {
  final String message;

  LoginFailure(this.message);
}