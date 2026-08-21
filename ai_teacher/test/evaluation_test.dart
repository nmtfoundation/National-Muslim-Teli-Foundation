import 'package:ai_teacher/core/config/app_config.dart';
import 'package:ai_teacher/core/constants/enums.dart';
import 'package:ai_teacher/data/seed/demo_seed.dart';
import 'package:ai_teacher/data/services/openai_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const config = AppConfig(
    openAiApiKey: '',
    elevenLabsApiKey: '',
    elevenLabsVoiceId: 'test',
    useFirebase: false,
    useCloudFunctions: false,
    functionsBaseUrl: '',
  );

  test('demo EVS chapter includes 10 mixed questions', () {
    expect(DemoSeed.plantsAroundUs.titleEn, 'Plants Around Us');
    expect(DemoSeed.questions, hasLength(10));
    expect(
      DemoSeed.questions.where((q) => q.type == QuestionType.oral),
      isNotEmpty,
    );
    expect(
      DemoSeed.questions.where((q) => q.type == QuestionType.mcq),
      isNotEmpty,
    );
    expect(
      DemoSeed.questions.where((q) => q.type == QuestionType.trueFalse),
      isNotEmpty,
    );
  });

  test('local evaluation accepts keyword oral answers', () async {
    final service = OpenAiService(config);
    final question = DemoSeed.questions.firstWhere((q) => q.id == 'q1');
    final result = await service.evaluateAnswer(
      question: question,
      studentAnswer: 'पानी और धूप',
      hindi: true,
    );
    expect(result.verdict, AnswerVerdict.correct);
  });

  test('local evaluation marks exact MCQ as correct', () async {
    final service = OpenAiService(config);
    final question = DemoSeed.questions.firstWhere((q) => q.id == 'q2');
    final result = await service.evaluateAnswer(
      question: question,
      studentAnswer: 'Root',
      hindi: false,
    );
    expect(result.verdict, AnswerVerdict.correct);
    expect(result.score, 1);
  });

  test('empty oral answer is incorrect', () async {
    final service = OpenAiService(config);
    final question = DemoSeed.questions.firstWhere((q) => q.id == 'q7');
    final result = await service.evaluateAnswer(
      question: question,
      studentAnswer: '   ',
      hindi: false,
    );
    expect(result.verdict, AnswerVerdict.incorrect);
  });
}
