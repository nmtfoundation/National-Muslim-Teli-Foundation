import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/attempt.dart';
import '../../data/seed/demo_seed.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class ScoreReportScreen extends ConsumerWidget {
  const ScoreReportScreen({
    super.key,
    required this.attemptId,
    required this.chapterId,
  });

  final String attemptId;
  final String chapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hindi = ref.watch(hindiProvider);
    final s = AppStrings.of(hindi);
    final studentId = ref.watch(sessionProvider).user?.id ?? DemoSeed.studentId;

    return FutureBuilder<List<Attempt>>(
      future: ref.read(progressRepositoryProvider).attemptsForStudent(studentId),
      builder: (context, snap) {
        final attempts = snap.data ?? [];
        Attempt? attempt;
        for (final a in attempts) {
          if (a.id == attemptId) attempt = a;
        }
        attempt ??= attempts.isEmpty ? null : attempts.last;
        if (attempt == null) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final percent = (attempt.percent / 100).clamp(0.0, 1.0);
        final minutes = (attempt.timeSpentSeconds / 60).ceil();
        return Scaffold(
          body: CartoonBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  MascotHeader(title: s.greatJob, subtitle: s.report),
                  const SizedBox(height: 20),
                  Center(
                    child: CircularPercentIndicator(
                      radius: 90,
                      lineWidth: 16,
                      percent: percent,
                      progressColor: AppColors.leaf,
                      backgroundColor: Colors.white,
                      circularStrokeCap: CircularStrokeCap.round,
                      center: Text(
                        '${attempt.percent.round()}%',
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _Stat(s.questionsAttempted, '${attempt.questionsAttempted}'),
                  _Stat(s.correct, '${attempt.correctAnswers}'),
                  _Stat(s.timeSpent, '$minutes min'),
                  const SizedBox(height: 16),
                  BigKidButton(
                    label: s.home,
                    icon: Icons.home_rounded,
                    color: AppColors.leaf,
                    onPressed: () => context.go('/student'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(value, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}
