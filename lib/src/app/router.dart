import 'package:educheck_web/src/presentation/module/admin/home/home_page.dart';
import 'package:educheck_web/src/presentation/module/login/login_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_page.dart';
import 'package:educheck_web/src/presentation/services/navigation_service.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  navigatorKey: serviceLocator<NavigationService>().navigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/admin',
      name: 'admin',
      builder: (context, state) => HomePage(),
    ),
    GoRoute(
      path: '/', 
      name: 'login', 
      builder: (context, state) => LoginPage()),
    GoRoute(
      path: '/teacher',
      name: 'teacher',
      builder: (context, state) => HomePageTeacher(),
    ),
  ],
);
