import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/bloc/auth/auth_bloc.dart';
import 'package:task_management/presenters/bloc/employee/employee_bloc.dart';
import 'package:task_management/presenters/bloc/manager/bloc/manager_bloc.dart';
import 'package:task_management/presenters/supabase/auth_service.dart';
import 'package:task_management/views/auth/screens/signin_screen.dart';
import 'package:task_management/views/auth/screens/signup_screen.dart';
import 'package:task_management/views/employee/screens/employee_screen.dart';
import 'package:task_management/views/manager/screens/all_tasks.dart';
import 'package:task_management/views/manager/screens/manage_employee_screen.dart';
import 'package:task_management/views/manager/screens/manager_screen.dart';
import 'package:task_management/views/profile/profile_screen.dart';

abstract class AppRouter {
  static final GoRouter config = GoRouter(
    initialLocation: '/auth/login',
    routes: <RouteBase>[
      ShellRoute(
        routes: [
          GoRoute(
            path: '/employee',
            builder: (context, state) => EmployeeScreen(),
          ),
          GoRoute(
            path: '/employee/cal',
            builder: (context, state) => CalendarScreen(),
          ),
        ],
        builder: (context, state, child) =>
            BlocProvider(create: (context) => EmployeeBloc(), child: child),
      ),
      //==========================================================
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => ManagerBloc()..add(LoadTasksEvent()),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/manager',
            builder: (context, state) => const ManagerScreen(),
          ),
          GoRoute(
            path: '/manager/alltasks',
            builder: (context, state) {
              final tasks = state.extra as List<TasksModel>;
              return AllTasksScreen(tasks: tasks);
            },
          ),
          GoRoute(
            path: '/manager/employees',
            builder: (context, state) => const ManageEmployeesScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => ProfileScreen(state.extra as ProfileModel),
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
