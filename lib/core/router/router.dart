import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/presenters/bloc/auth/auth_bloc.dart';
import 'package:task_management/presenters/supabase/auth_service.dart';
import 'package:task_management/views/auth/screens/signin_screen.dart';
import 'package:task_management/views/auth/screens/signup_screen.dart';
import 'package:task_management/views/employee/employee_screen.dart';

abstract class AppRouter {
  static final GoRouter config = GoRouter(
    initialLocation: '/auth/login',
    routes: <RouteBase>[
      GoRoute(
        path: '/employee',
        builder: (context, state) =>
            EmployeeScreen(mainUser: GetIt.I.get<MainUser>()),
      ),
      GoRoute(path: '/manager', builder: (context, state) => SigninScreen()),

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
