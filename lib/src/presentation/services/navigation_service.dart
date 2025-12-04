import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  
  // Navigate to login page and clear history
  Future<void> navigateToLoginPage() async {
    if (navigatorKey.currentContext != null) {
      GoRouter.of(navigatorKey.currentContext!).go('/');
    }
    return; // Return a completed Future
  }
}