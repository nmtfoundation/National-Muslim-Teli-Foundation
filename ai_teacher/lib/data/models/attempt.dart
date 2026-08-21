import '../../core/constants/enums.dart';

class AttemptAnswer {
  const AttemptAnswer({
    required this.questionId,
    required this.studentAnswer,
    required this.verdict,
    required this.explanationEn,
    required this.explanationHi,
    this.score = 0,
  });

  final String questionId;
  final String studentAnswer;
  final AnswerVerdict verdict;
  final String explanationEn;
  final String explanationHi;
  final double score;

  Map<String, dynamic> toMap() => {
        'questionId': questionId,
        'studentAnswer': studentAnswer,
        'verdict': verdict.storageValue,
        'explanationEn': explanationEn,
        'explanationHi': explanationHi,
        'score': score,
      };

  factory AttemptAnswer.fromMap(Map<String, dynamic> map) {
    return AttemptAnswer(
      questionId: map['questionId'] as String? ?? '',
      studentAnswer: map['studentAnswer'] as String? ?? '',
      verdict: AnswerVerdictLabel.fromStorage(map['verdict'] as String? ?? ''),
      explanationEn: map['explanationEn'] as String? ?? '',
      explanationHi: map['explanationHi'] as String? ?? '',
      score: (map['score'] as num?)?.toDouble() ?? 0,
    );
  }
}

class Attempt {
  const Attempt({
    required this.id,
    required this.studentId,
    required this.chapterId,
    required this.startedAt,
    required this.questionsAttempted,
    required this.correctAnswers,
    required this.timeSpentSeconds,
    required this.answers,
    this.completedAt,
  });

  final String id;
  final String studentId;
  final String chapterId;
  final DateTime startedAt;
  final DateTime? completedAt;
  final int questionsAttempted;
  final int correctAnswers;
  final int timeSpentSeconds;
  final List<AttemptAnswer> answers;

  double get percent =>
      questionsAttempted == 0 ? 0 : (correctAnswers / questionsAttempted) * 100;

  Map<String, dynamic> toMap() => {
        'studentId': studentId,
        'chapterId': chapterId,
        'startedAt': startedAt.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
        'questionsAttempted': questionsAttempted,
        'correctAnswers': correctAnswers,
        'timeSpentSeconds': timeSpentSeconds,
        'answers': answers.map((a) => a.toMap()).toList(),
      };

  factory Attempt.fromMap(String id, Map<String, dynamic> map) {
    return Attempt(
      id: id,
      studentId: map['studentId'] as String? ?? '',
      chapterId: map['chapterId'] as String? ?? '',
      startedAt: DateTime.tryParse(map['startedAt'] as String? ?? '') ??
          DateTime.now(),
      completedAt: DateTime.tryParse(map['completedAt'] as String? ?? ''),
      questionsAttempted: map['questionsAttempted'] as int? ?? 0,
      correctAnswers: map['correctAnswers'] as int? ?? 0,
      timeSpentSeconds: map['timeSpentSeconds'] as int? ?? 0,
      answers: (map['answers'] as List? ?? [])
          .map((e) => AttemptAnswer.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}
