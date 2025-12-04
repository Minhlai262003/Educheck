import 'package:educheck_web/src/presentation/services/navigation_service.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class DialogHelper {
  static Future<dynamic> showNotification(String? result) {
    if (result == null ||
        result.isEmpty ||
        result.contains("Unauthenticated") ||
        result.contains("silent_auth_error") ||
        result.contains("Unknown error")) {
      return Future.value(); // Return completed future without showing dialog
    }
    final navigator = serviceLocator<NavigationService>().navigatorKey;
    print('Navigator context: ${navigator.currentContext}');

    if (navigator.currentState == null) return Future.value();
    return showDialog(
      context: navigator.currentContext!,
      builder:
          (_) => AlertDialog(
            title: Text(
              result,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(navigator.currentContext!).pop();
                },
                child: Text("OK"),
              ),
            ],
          ),
    );
  }
}
