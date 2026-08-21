import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/report.dart';
import '../../data/seed/demo_seed.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class ParentDashboardScreen extends ConsumerWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hindi = ref.watch(hindiProvider);
    final s = AppStrings.of(hindi);
    final parent = ref.watch(sessionProvider).user;
    final childId = parent?.childIds.isNotEmpty == true
        ? parent!.childIds.first
        : DemoSeed.studentId;

    return FutureBuilder<PerformanceReport>(
      future: ref.read(progressRepositoryProvider).buildReport(childId),
      builder: (context, snap) {
        final report = snap.data;
        return Scaffold(
          body: CartoonBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  MascotHeader(title: s.parent, subtitle: s.childProgress),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () async {
                        await ref.read(sessionProvider.notifier).logout();
                        if (context.mounted) context.go('/');
                      },
                      child: Text(s.logout),
                    ),
                  ),
                  if (report == null)
                    const Center(child: CircularProgressIndicator())
                  else ...[
                    _InfoCard(
                      title: s.dailyTime,
                      value: '${(report.dailyLearningSeconds / 60).ceil()} min',
                    ),
                    const SizedBox(height: 10),
                    Text(s.score),
                    LinearPercentIndicator(
                      lineHeight: 22,
                      percent: (report.scorePercent / 100).clamp(0.0, 1.0),
                      progressColor: AppColors.leaf,
                      backgroundColor: Colors.white,
                      barRadius: const Radius.circular(16),
                      center: Text('${report.scorePercent.round()}%'),
                    ),
                    const SizedBox(height: 16),
                    Text(s.completedChapters),
                    Text(
                      report.completedChapterIds.isEmpty
                          ? (hindi ? 'अभी कोई पाठ पूरा नहीं' : 'No chapter completed yet')
                          : report.completedChapterIds.join(', '),
                    ),
                    const SizedBox(height: 16),
                    Text(s.weakChapters),
                    Text(
                      report.weakChapters.isEmpty
                          ? (hindi ? 'कोई कमज़ोर पाठ नहीं 🌟' : 'No weak chapters 🌟')
                          : report.weakChapters.join(', '),
                    ),
                    const SizedBox(height: 16),
                    Text(s.trend),
                    SizedBox(
                      height: 180,
                      child: report.trendPercents.isEmpty
                          ? Center(
                              child: Text(
                                hindi
                                    ? 'जब बच्चा प्रश्न हल करेगा, ग्राफ दिखेगा।'
                                    : 'The graph appears after the child answers questions.',
                              ),
                            )
                          : LineChart(
                              LineChartData(
                                minY: 0,
                                maxY: 100,
                                titlesData: const FlTitlesData(show: false),
                                borderData: FlBorderData(show: false),
                                gridData: const FlGridData(show: false),
                                lineBarsData: [
                                  LineChartBarData(
                                    isCurved: true,
                                    color: AppColors.leaf,
                                    spots: [
                                      for (var i = 0;
                                          i < report.trendPercents.length;
                                          i++)
                                        FlSpot(
                                          i.toDouble(),
                                          report.trendPercents[i],
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Text('⏱️', style: TextStyle(fontSize: 28)),
        title: Text(title),
        trailing: Text(value, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}
