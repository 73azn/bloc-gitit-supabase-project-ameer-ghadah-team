import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/presenters/bloc/auth/auth_bloc.dart';
import 'package:task_management/presenters/supabase/auth_service.dart';
import 'package:task_management/views/auth/screens/signin_screen.dart';
import 'package:task_management/views/auth/screens/signup_screen.dart';
import 'package:task_management/views/employee/screens/employee_screen.dart';

abstract class AppRouter {
  static final GoRouter config = GoRouter(
    initialLocation: '/auth/login',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const EmployeeScreen();
        },
      ),
      ShellRoute(
        builder: (context, state, child) {
          final AuthService authService = AuthService();
          return BlocProvider(
            create: (context) => AuthBloc(authService),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/auth/login',
            builder: (context, state) => SigninScreen(),
          ),
          GoRoute(
            path: "/auth/signup",
            builder: (context, state) => SignupScreen(),
          ),
        ],
      ),
    ],
  );
}
