enum UserRole { student, parent, admin }

enum QuestionType { oral, mcq, trueFalse }

enum AnswerVerdict { correct, partiallyCorrect, incorrect }

extension AnswerVerdictLabel on AnswerVerdict {
  String get storageValue {
    switch (this) {
      case AnswerVerdict.correct:
        return 'correct';
      case AnswerVerdict.partiallyCorrect:
        return 'partially_correct';
      case AnswerVerdict.incorrect:
        return 'incorrect';
    }
  }

  static AnswerVerdict fromStorage(String value) {
    switch (value) {
      case 'correct':
        return AnswerVerdict.correct;
      case 'partially_correct':
        return AnswerVerdict.partiallyCorrect;
      default:
        return AnswerVerdict.incorrect;
    }
  }
}
