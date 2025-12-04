import 'package:flutter/material.dart';
import 'package:educheck_web/src/presentation/responsive.dart';
import 'package:educheck_web/src/presentation/module/login/widget/login_form_widget.dart';
import 'package:educheck_web/src/presentation/module/login/login_bloc.dart';
import 'package:educheck_web/src/setup_locator.dart';

Widget buildBubble(double size, Color color) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loginBloc = serviceLocator<LoginBloc>();

    return Scaffold(
      body: Stack(
        children: [
          // Background bubbles
          Positioned(
            top: 50,
            left: 30,
            child: buildBubble(100, Colors.blue.withAlpha(50)),
          ),
          Positioned(
            top: 200,
            right: 50,
            child: buildBubble(150, Colors.blue.withAlpha(75)),
          ),
          Positioned(
            bottom: 100,
            left: 80,
            child: buildBubble(120, Colors.blue.withAlpha(25)),
          ),
          Positioned(
            bottom: 50,
            right: 30,
            child: buildBubble(80, Colors.blue.withAlpha(55)),
          ),
          // Main content
          Responsive(
            mobile: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.school, size: 100, color: Colors.blueGrey),
                        SizedBox(height: 10),
                        Text(
                          'EduCheck',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: LoginForm(
                      key: UniqueKey(), 
                      loginBloc: loginBloc,
                     ) // Pass the bloc to LoginForm
                  ),
                ),
              ],
            ),
            desktop: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.school, size: 200, color: Colors.blueGrey),
                        SizedBox(height: 20),
                        Text(
                          'EduCheck',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: LoginForm(
                        key: UniqueKey(), // Ensure a unique key for each instance
                        loginBloc: loginBloc,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
