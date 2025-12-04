import 'package:flutter/material.dart';
import 'package:educheck_web/src/presentation/module/login/login_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class LoginForm extends StatefulWidget {
  final LoginBloc loginBloc;

  const LoginForm({super.key, required this.loginBloc});

  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  LoginState? _lastProcessedState; // Track the last processed state
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<LoginState>(
      stream: widget.loginBloc.loginStateStream,
      builder: (context, snapshot) {
        final state = snapshot.data;

        // Handle state changes only if the state has changed
        if (state != null && state != _lastProcessedState) {
          _lastProcessedState = state;

          if (state is LoginSuccessAdmin) {
            // Navigate to the home page
            widget.loginBloc.reset();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.goNamed('admin');
            });
            widget.loginBloc.reset();
          } else if (state is LoginSuccessTeacher) {
            // Navigate to the teacher home page
            widget.loginBloc.reset();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.goNamed('teacher');
            });
            widget.loginBloc.reset();
          }
          else if (state is LoginFailure) {
            // Show error dialog
            WidgetsBinding.instance.addPostFrameCallback((_) {
              showDialog(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: Text("Login Failed"),
                      content: Text(state.message),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("OK"),
                        ),
                      ],
                    ),
              );
            });
          }
        }

        return Form(
          key: _formKey,
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(25),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: usernameController,
                  onFieldSubmitted: (value) {
                    if (_formKey.currentState!.validate()) {
                      final email = usernameController.text;
                      final password = passwordController.text;
                      final platform = kIsWeb ? 0 : 1;
                      widget.loginBloc.login(
                        email,
                        password,
                        platform, 
                      ); // Gọi login khi nhấn Enter
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Colors.blueGrey[50],
                    contentPadding: EdgeInsets.only(left: 30),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );

                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: passwordController,
                  obscureText: !_isPasswordVisible,
                  onFieldSubmitted: (value) {
                    if (_formKey.currentState!.validate()) {
                      final email = usernameController.text;
                      final password = passwordController.text;
                      final platform = kIsWeb ? 0 : 1; // Giả sử 1 là web, 2 là mobile
                      widget.loginBloc.login(
                        email,
                        password,
                        platform,
                      ); // Gọi login khi nhấn Enter
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Password',
                    filled: true,
                    hintStyle: TextStyle(color: Colors.grey),
                    fillColor: Colors.blueGrey[50],
                    contentPadding: EdgeInsets.only(left: 30),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueGrey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.blueGrey,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final email = usernameController.text;
                      final password = passwordController.text;
                      final platform = kIsWeb ? 0 : 1;
                      // Call the login method in LoginBloc
                      widget.loginBloc.login(email, password, platform);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Center(
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
