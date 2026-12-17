import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/task_list_screen.dart';
import '../screens/todo_detail_screen.dart';

Page<void> _animatedPage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.06),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      );
    },
  );
}

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const TaskListScreen()),
    GoRoute(
      path: '/todo/new',
      pageBuilder: (context, state) =>
          _animatedPage(state, const TodoDetailScreen()),
    ),
    GoRoute(
      path: '/todo/:id',
      pageBuilder: (context, state) => _animatedPage(
        state,
        TodoDetailScreen(todoId: state.pathParameters['id']),
      ),
    ),
  ],
);
