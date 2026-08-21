import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';
import 'presentation/providers/app_providers.dart';
import 'presentation/screens/admin_home_screen.dart';
import 'presentation/screens/chapter_reader_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/parent_dashboard_screen.dart';
import 'presentation/screens/quiz_screen.dart';
import 'presentation/screens/score_report_screen.dart';
import 'presentation/screens/student_home_screen.dart';

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (c, s) => const LoginScreen()),
    GoRoute(path: '/student', builder: (c, s) => const StudentHomeScreen()),
    GoRoute(
      path: '/student/chapter/:id',
      builder: (c, s) => ChapterReaderScreen(chapterId: s.pathParameters['id']!),
    ),
    GoRoute(
      path: '/student/chapter/:id/quiz',
      builder: (c, s) => QuizScreen(
        chapterId: s.pathParameters['id']!,
        listenSeconds: int.tryParse(s.uri.queryParameters['listen'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/student/report/:attemptId',
      builder: (c, s) => ScoreReportScreen(
        attemptId: s.pathParameters['attemptId']!,
        chapterId: s.uri.queryParameters['chapter'] ?? '',
      ),
    ),
    GoRoute(path: '/parent', builder: (c, s) => const ParentDashboardScreen()),
    GoRoute(path: '/admin', builder: (c, s) => const AdminHomeScreen()),
  ],
);

class AiTeacherApp extends ConsumerWidget {
  const AiTeacherApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(hindiProvider);
    return MaterialApp.router(
      title: 'AI Teacher',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: _router,
    );
  }
}
