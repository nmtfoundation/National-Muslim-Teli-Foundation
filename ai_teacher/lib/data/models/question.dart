import '../../core/constants/enums.dart';

class Question {
  const Question({
    required this.id,
    required this.chapterId,
    required this.type,
    required this.promptEn,
    required this.promptHi,
    required this.expectedAnswerEn,
    required this.expectedAnswerHi,
    required this.explanationEn,
    required this.explanationHi,
    this.optionsEn = const [],
    this.optionsHi = const [],
    this.keywords = const [],
    this.order = 0,
  });

  final String id;
  final String chapterId;
  final QuestionType type;
  final String promptEn;
  final String promptHi;
  final String expectedAnswerEn;
  final String expectedAnswerHi;
  final String explanationEn;
  final String explanationHi;
  final List<String> optionsEn;
  final List<String> optionsHi;
  final List<String> keywords;
  final int order;

  String prompt(bool hindi) => hindi ? promptHi : promptEn;
  String expected(bool hindi) => hindi ? expectedAnswerHi : expectedAnswerEn;
  String explanation(bool hindi) => hindi ? explanationHi : explanationEn;
  List<String> options(bool hindi) => hindi ? optionsHi : optionsEn;

  Map<String, dynamic> toMap() => {
        'chapterId': chapterId,
        'type': type.name,
        'promptEn': promptEn,
        'promptHi': promptHi,
        'expectedAnswerEn': expectedAnswerEn,
        'expectedAnswerHi': expectedAnswerHi,
        'explanationEn': explanationEn,
        'explanationHi': explanationHi,
        'optionsEn': optionsEn,
        'optionsHi': optionsHi,
        'keywords': keywords,
        'order': order,
      };

  factory Question.fromMap(String id, Map<String, dynamic> map) {
    return Question(
      id: id,
      chapterId: map['chapterId'] as String? ?? '',
      type: QuestionType.values.firstWhere(
        (t) => t.name == map['type'],
        orElse: () => QuestionType.oral,
      ),
      promptEn: map['promptEn'] as String? ?? '',
      promptHi: map['promptHi'] as String? ?? '',
      expectedAnswerEn: map['expectedAnswerEn'] as String? ?? '',
      expectedAnswerHi: map['expectedAnswerHi'] as String? ?? '',
      explanationEn: map['explanationEn'] as String? ?? '',
      explanationHi: map['explanationHi'] as String? ?? '',
      optionsEn: List<String>.from(map['optionsEn'] as List? ?? const []),
      optionsHi: List<String>.from(map['optionsHi'] as List? ?? const []),
      keywords: List<String>.from(map['keywords'] as List? ?? const []),
      order: map['order'] as int? ?? 0,
    );
  }
}
