class PerformanceReport {
  const PerformanceReport({
    required this.id,
    required this.studentId,
    required this.generatedAt,
    required this.scorePercent,
    required this.dailyLearningSeconds,
    required this.completedChapterIds,
    required this.weakChapters,
    required this.trendPercents,
  });

  final String id;
  final String studentId;
  final DateTime generatedAt;
  final double scorePercent;
  final int dailyLearningSeconds;
  final List<String> completedChapterIds;
  final List<String> weakChapters;
  final List<double> trendPercents;

  Map<String, dynamic> toMap() => {
        'studentId': studentId,
        'generatedAt': generatedAt.toIso8601String(),
        'scorePercent': scorePercent,
        'dailyLearningSeconds': dailyLearningSeconds,
        'completedChapterIds': completedChapterIds,
        'weakChapters': weakChapters,
        'trendPercents': trendPercents,
      };

  factory PerformanceReport.fromMap(String id, Map<String, dynamic> map) {
    return PerformanceReport(
      id: id,
      studentId: map['studentId'] as String? ?? '',
      generatedAt: DateTime.tryParse(map['generatedAt'] as String? ?? '') ??
          DateTime.now(),
      scorePercent: (map['scorePercent'] as num?)?.toDouble() ?? 0,
      dailyLearningSeconds: map['dailyLearningSeconds'] as int? ?? 0,
      completedChapterIds:
          List<String>.from(map['completedChapterIds'] as List? ?? const []),
      weakChapters: List<String>.from(map['weakChapters'] as List? ?? const []),
      trendPercents: (map['trendPercents'] as List? ?? const [])
          .map((e) => (e as num).toDouble())
          .toList(),
    );
  }
}
