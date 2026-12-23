import 'package:buuds/LoginScreen.dart';
import 'package:buuds/Screens/HomeScreen.dart';
import 'package:buuds/SignupScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'NavigationBar.dart';

class AppRoutes {
  static const login = "/login";
  static const signup = "/signup";
  static const homeScreen = "/home";
}

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(path: AppRoutes.login, builder: (context, state) => LoginScreen()),
    GoRoute(path: AppRoutes.signup, builder: (context, state) => SignUp()),
    GoRoute(
      path: AppRoutes.homeScreen,
      builder: (context, state) => CustomNavigationBar(),
    ),
  ],
  debugLogDiagnostics: true,
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text("This router is not available"))),
);
