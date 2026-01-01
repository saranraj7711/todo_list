import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart';

import '../screens/login.dart';
import '../screens/register.dart';
import '../screens/todoApp_screens/addPage.dart';
import '../screens/todoApp_screens/completedPage.dart';
import '../screens/todoApp_screens/homePage.dart';
import '../screens/todoApp_screens/todoMainPage.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => ToDoApp(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => RegisterPage(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return ToDoHomePage(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const ToDoHome(),
        ),
        GoRoute(
          path: '/add',
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>?;

            return ToDoAdd(
              up_id: data?['id'],
              up_header: data?['header'],
              up_detail: data?['detail'],
              up_date: data?['date'],
            );
          },
        ),
        GoRoute(
          path: '/complete',
          builder: (context, state) => const ToDoComplete(),
        ),
      ],
    ),
  ],
);
