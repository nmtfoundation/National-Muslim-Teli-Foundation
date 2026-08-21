import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../../core/config/app_config.dart';
import '../models/app_user.dart';
import '../models/attempt.dart';
import '../models/report.dart';
import '../seed/demo_seed.dart';

class ProgressRepository {
  ProgressRepository(this._config);

  final AppConfig _config;
  final _uuid = const Uuid();
  final List<Attempt> _attempts = [];
  final List<AppUser> _students = [DemoSeed.student];

  Future<Attempt> saveAttempt(Attempt attempt) async {
    final withId = Attempt(
      id: attempt.id.isEmpty ? _uuid.v4() : attempt.id,
      studentId: attempt.studentId,
      chapterId: attempt.chapterId,
      startedAt: attempt.startedAt,
      completedAt: attempt.completedAt,
      questionsAttempted: attempt.questionsAttempted,
      correctAnswers: attempt.correctAnswers,
      timeSpentSeconds: attempt.timeSpentSeconds,
      answers: attempt.answers,
    );
    if (_config.useFirebase) {
      await FirebaseFirestore.instance
          .collection('attempts')
          .doc(withId.id)
          .set(withId.toMap());
      await _upsertReport(withId.studentId);
    } else {
      _attempts.add(withId);
    }
    return withId;
  }

  Future<List<Attempt>> attemptsForStudent(String studentId) async {
    if (_config.useFirebase) {
      final snap = await FirebaseFirestore.instance
          .collection('attempts')
          .where('studentId', isEqualTo: studentId)
          .get();
      return snap.docs.map((d) => Attempt.fromMap(d.id, d.data())).toList()
        ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    }
    return _attempts.where((a) => a.studentId == studentId).toList()
      ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
  }

  Future<List<AppUser>> fetchStudents() async {
    if (_config.useFirebase) {
      final snap = await FirebaseFirestore.instance.collection('students').get();
      return snap.docs.map((d) => AppUser.fromMap(d.id, d.data())).toList();
    }
    return List.of(_students);
  }

  Future<PerformanceReport> buildReport(String studentId) async {
    final attempts = await attemptsForStudent(studentId);
    final today = DateTime.now();
    final todaySeconds = attempts
        .where((a) =>
            a.startedAt.year == today.year &&
            a.startedAt.month == today.month &&
            a.startedAt.day == today.day)
        .fold<int>(0, (p, a) => p + a.timeSpentSeconds);
    final completed = attempts
        .where((a) => a.percent >= 60)
        .map((a) => a.chapterId)
        .toSet()
        .toList();
    final byChapter = <String, List<double>>{};
    for (final a in attempts) {
      byChapter.putIfAbsent(a.chapterId, () => []).add(a.percent);
    }
    final weak = byChapter.entries
        .where((e) => e.value.last < 60)
        .map((e) => e.key)
        .toList();
    final trend = attempts.map((a) => a.percent).toList();
    final avg = attempts.isEmpty
        ? 0.0
        : attempts.map((a) => a.percent).reduce((a, b) => a + b) /
            attempts.length;

    final report = PerformanceReport(
      id: _uuid.v4(),
      studentId: studentId,
      generatedAt: DateTime.now(),
      scorePercent: avg,
      dailyLearningSeconds: todaySeconds,
      completedChapterIds: completed,
      weakChapters: weak,
      trendPercents: trend,
    );

    if (_config.useFirebase) {
      await FirebaseFirestore.instance
          .collection('reports')
          .doc(report.id)
          .set(report.toMap());
    }
    return report;
  }

  Future<void> _upsertReport(String studentId) async {
    await buildReport(studentId);
  }
}
