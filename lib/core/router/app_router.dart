import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:playta/features/home/presentation/home_screen.dart';
import 'package:playta/features/lesson/presentation/lesson_screen.dart';
import 'package:playta/features/progress/presentation/progress_screen.dart';



final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'lesson/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return LessonScreen(id: id);
          }
        ),
        GoRoute(
          path: 'progress',
          builder: (context, state) => const ProgressScreen(),
        ),
      ],
    ),
  ]);
});