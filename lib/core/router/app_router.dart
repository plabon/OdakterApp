import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';

/// Application Router Configuration using GoRouter
///
/// Define all your routes here. Use nested routes for complex navigation.
class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.homeName,
        builder: (context, state) => const HomePage(),
      ),
      // Add more routes here
      // Example:
      // GoRoute(
      //   path: AppRoutes.login,
      //   name: AppRoutes.loginName,
      //   builder: (context, state) => const LoginPage(),
      // ),
      // GoRoute(
      //   path: AppRoutes.profile,
      //   name: AppRoutes.profileName,
      //   builder: (context, state) => const ProfilePage(),
      // ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}

/// Route paths and names
///
/// Define all route constants here for type-safe navigation
abstract class AppRoutes {
  // Home
  static const String home = '/';
  static const String homeName = 'home';

  // Auth routes (example)
  // static const String login = '/login';
  // static const String loginName = 'login';
  // static const String register = '/register';
  // static const String registerName = 'register';

  // Profile routes (example)
  // static const String profile = '/profile';
  // static const String profileName = 'profile';
  // static const String profileEdit = '/profile/edit';
  // static const String profileEditName = 'profileEdit';
}
