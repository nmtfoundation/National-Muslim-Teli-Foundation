import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/config/app_config.dart';
import '../../core/constants/enums.dart';
import '../models/question.dart';

class EvaluationResult {
  const EvaluationResult({
    required this.verdict,
    required this.score,
    required this.explanationEn,
    required this.explanationHi,
  });

  final AnswerVerdict verdict;
  final double score;
  final String explanationEn;
  final String explanationHi;
}

class OpenAiService {
  OpenAiService(this._config, {http.Client? client})
      : _client = client ?? http.Client();

  final AppConfig _config;
  final http.Client _client;

  Future<EvaluationResult> evaluateAnswer({
    required Question question,
    required String studentAnswer,
    required bool hindi,
  }) async {
    if (!_config.hasOpenAi) {
      return _localEvaluate(question, studentAnswer);
    }

    final system = '''
You are a kind Class 1 teacher. Compare the student's spoken/written answer with the expected answer.
Be generous with synonyms, Hindi/English mix, and incomplete but correct ideas.
Return ONLY JSON:
{"verdict":"correct"|"partially_correct"|"incorrect","score":0.0-1.0,"explanationEn":"...","explanationHi":"..."}
Keep explanations short, warm, and Class-1 friendly.
''';

    final user = '''
Question (EN): ${question.promptEn}
Question (HI): ${question.promptHi}
Expected (EN): ${question.expectedAnswerEn}
Expected (HI): ${question.expectedAnswerHi}
Keywords: ${question.keywords.join(', ')}
Student answer: $studentAnswer
Preferred language: ${hindi ? 'Hindi' : 'English'}
''';

    try {
      if (_config.useCloudFunctions && _config.functionsBaseUrl.isNotEmpty) {
        final response = await _client.post(
          Uri.parse('${_config.functionsBaseUrl}/evaluateAnswer'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'question': question.toMap(),
            'studentAnswer': studentAnswer,
            'hindi': hindi,
          }),
        );
        return _parse(response.body, question);
      }

      final response = await _client.post(
        Uri.parse('https://api.openai.com/v1/chat/completions'),
        headers: {
          'Authorization': 'Bearer ${_config.openAiApiKey}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini',
          'temperature': 0.2,
          'response_format': {'type': 'json_object'},
          'messages': [
            {'role': 'system', 'content': system},
            {'role': 'user', 'content': user},
          ],
        }),
      );
      if (response.statusCode >= 400) {
        return _localEvaluate(question, studentAnswer);
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final content =
          data['choices'][0]['message']['content'] as String? ?? '{}';
      return _parse(content, question);
    } catch (_) {
      return _localEvaluate(question, studentAnswer);
    }
  }

  EvaluationResult _parse(String raw, Question question) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return EvaluationResult(
        verdict: AnswerVerdictLabel.fromStorage(map['verdict'] as String? ?? ''),
        score: (map['score'] as num?)?.toDouble() ?? 0,
        explanationEn: map['explanationEn'] as String? ?? question.explanationEn,
        explanationHi: map['explanationHi'] as String? ?? question.explanationHi,
      );
    } catch (_) {
      return _localEvaluate(question, '');
    }
  }

  EvaluationResult _localEvaluate(Question question, String studentAnswer) {
    final answer = _normalize(studentAnswer);
    final expected = _normalize(
      '${question.expectedAnswerEn} ${question.expectedAnswerHi}',
    );
    if (answer.isEmpty) {
      return EvaluationResult(
        verdict: AnswerVerdict.incorrect,
        score: 0,
        explanationEn: question.explanationEn,
        explanationHi: question.explanationHi,
      );
    }
    if (answer == _normalize(question.expectedAnswerEn) ||
        answer == _normalize(question.expectedAnswerHi) ||
        expected.contains(answer) ||
        answer.contains(_normalize(question.expectedAnswerEn)) ||
        answer.contains(_normalize(question.expectedAnswerHi))) {
      return EvaluationResult(
        verdict: AnswerVerdict.correct,
        score: 1,
        explanationEn: question.explanationEn,
        explanationHi: question.explanationHi,
      );
    }
    final hits = question.keywords
        .where((k) => answer.contains(_normalize(k)))
        .length;
    if (hits >= 2 || (question.keywords.length == 1 && hits == 1)) {
      return EvaluationResult(
        verdict: AnswerVerdict.correct,
        score: 1,
        explanationEn: question.explanationEn,
        explanationHi: question.explanationHi,
      );
    }
    if (hits == 1) {
      return EvaluationResult(
        verdict: AnswerVerdict.partiallyCorrect,
        score: 0.5,
        explanationEn: question.explanationEn,
        explanationHi: question.explanationHi,
      );
    }
    return EvaluationResult(
      verdict: AnswerVerdict.incorrect,
      score: 0,
      explanationEn: question.explanationEn,
      explanationHi: question.explanationHi,
    );
  }

  String _normalize(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\u0900-\u097F\s]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
