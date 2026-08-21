import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/enums.dart';
import '../../data/models/attempt.dart';
import '../../data/models/question.dart';
import '../../data/services/openai_service.dart';
import '../../data/services/voice_recorder.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({
    super.key,
    required this.chapterId,
    required this.listenSeconds,
  });

  final String chapterId;
  final int listenSeconds;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  List<Question> _questions = [];
  int _index = 0;
  bool _loading = true;
  bool _recording = false;
  bool _evaluating = false;
  final _typed = TextEditingController();
  String? _transcript;
  EvaluationResult? _result;
  final _answers = <AttemptAnswer>[];
  final _startedAt = DateTime.now();
  late final VoiceRecorder _recorder;

  @override
  void initState() {
    super.initState();
    _recorder = VoiceRecorder();
    _load();
  }

  @override
  void dispose() {
    _typed.dispose();
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final qs = await ref
        .read(contentRepositoryProvider)
        .fetchQuestions(widget.chapterId);
    setState(() {
      _questions = qs;
      _loading = false;
    });
    if (qs.isNotEmpty) {
      await _speakPrompt(qs.first);
    }
  }

  Future<void> _speakPrompt(Question q) async {
    final hindi = ref.read(hindiProvider);
    await ref.read(ttsControllerProvider).speak(q.prompt(hindi), hindi: hindi);
  }

  Question get _current => _questions[_index];

  Future<void> _toggleMic() async {
    final hindi = ref.read(hindiProvider);
    if (_recording) {
      setState(() => _recording = false);
      final file = await _recorder.stop();
      if (file == null) return;
      setState(() => _evaluating = true);
      try {
        final text = await ref.read(whisperServiceProvider).transcribeBytes(
              await file.readAsBytes(),
              filename: file.uri.pathSegments.last,
              language: hindi ? 'hi' : 'en',
            );
        setState(() => _transcript = text);
        await _evaluate(text);
      } catch (_) {
        setState(() {
          _evaluating = false;
          _transcript = null;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                hindi
                    ? 'वॉइस सेवा उपलब्ध नहीं। उत्तर लिखो या टाइप करो।'
                    : 'Voice service unavailable. Type your answer instead.',
              ),
            ),
          );
        }
      }
    } else {
      await _recorder.start();
      setState(() => _recording = true);
    }
  }

  Future<void> _evaluate(String answer) async {
    setState(() => _evaluating = true);
    final hindi = ref.read(hindiProvider);
    final result = await ref.read(openAiServiceProvider).evaluateAnswer(
          question: _current,
          studentAnswer: answer,
          hindi: hindi,
        );
    setState(() {
      _result = result;
      _evaluating = false;
    });
    await ref.read(ttsControllerProvider).speak(
          hindi ? result.explanationHi : result.explanationEn,
          hindi: hindi,
        );
  }

  Future<void> _chooseOption(String option) async {
    setState(() => _transcript = option);
    await _evaluate(option);
  }

  Future<void> _next() async {
    if (_result != null) {
      _answers.add(
        AttemptAnswer(
          questionId: _current.id,
          studentAnswer: _transcript ?? _typed.text,
          verdict: _result!.verdict,
          explanationEn: _result!.explanationEn,
          explanationHi: _result!.explanationHi,
          score: _result!.score,
        ),
      );
    }
    if (_index >= _questions.length - 1) {
      await _finish();
      return;
    }
    setState(() {
      _index++;
      _result = null;
      _transcript = null;
      _typed.clear();
    });
    await _speakPrompt(_current);
  }

  Future<void> _finish() async {
    final user = ref.read(sessionProvider).user;
    final correct =
        _answers.where((a) => a.verdict == AnswerVerdict.correct).length;
    final attempt = Attempt(
      id: '',
      studentId: user?.id ?? 'anonymous',
      chapterId: widget.chapterId,
      startedAt: _startedAt,
      completedAt: DateTime.now(),
      questionsAttempted: _answers.length,
      correctAnswers: correct,
      timeSpentSeconds:
          DateTime.now().difference(_startedAt).inSeconds + widget.listenSeconds,
      answers: List.of(_answers),
    );
    final saved = await ref.read(progressRepositoryProvider).saveAttempt(attempt);
    if (mounted) {
      context.go('/student/report/${saved.id}?chapter=${widget.chapterId}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final hindi = ref.watch(hindiProvider);
    final s = AppStrings.of(hindi);
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_questions.isEmpty) {
      return Scaffold(body: Center(child: Text(s.startQuestions)));
    }
    final q = _current;
    return Scaffold(
      body: CartoonBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                '${s.startQuestions} ${_index + 1}/${_questions.length}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Chip(
                label: Text(
                  q.type == QuestionType.oral
                      ? s.oral
                      : q.type == QuestionType.mcq
                          ? s.mcq
                          : s.trueFalse,
                ),
                backgroundColor: AppColors.sun,
              ),
              const SizedBox(height: 8),
              SpeechBubble(text: '${s.teacherSays}: ${q.prompt(hindi)}'),
              const SizedBox(height: 16),
              if (q.type == QuestionType.oral) ...[
                BigKidButton(
                  label: _recording ? s.stop : s.tapToSpeak,
                  icon: _recording ? Icons.stop_rounded : Icons.mic_rounded,
                  color: _recording ? AppColors.incorrect : AppColors.blossom,
                  onPressed: _evaluating ? null : _toggleMic,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _typed,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: hindi ? 'या यहाँ लिखो' : 'Or type here',
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _evaluating || _typed.text.trim().isEmpty
                      ? null
                      : () {
                          setState(() => _transcript = _typed.text);
                          _evaluate(_typed.text);
                        },
                  child: Text(s.submit),
                ),
              ] else ...[
                ...q.options(hindi).map(
                      (opt) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: BigKidButton(
                          label: opt,
                          icon: Icons.touch_app_rounded,
                          color: AppColors.leaf,
                          onPressed: _result == null && !_evaluating
                              ? () => _chooseOption(opt)
                              : null,
                        ),
                      ),
                    ),
              ],
              if (_evaluating) ...[
                const SizedBox(height: 16),
                Text(s.evaluating, textAlign: TextAlign.center),
                const LinearProgressIndicator(),
              ],
              if (_transcript != null) ...[
                const SizedBox(height: 12),
                Text('${s.yourAnswer}: $_transcript'),
              ],
              if (_result != null) ...[
                const SizedBox(height: 12),
                _VerdictCard(result: _result!, hindi: hindi, strings: s),
                const SizedBox(height: 12),
                BigKidButton(
                  label: _index == _questions.length - 1 ? s.report : s.next,
                  icon: Icons.arrow_forward_rounded,
                  color: AppColors.grape,
                  onPressed: _next,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _VerdictCard extends StatelessWidget {
  const _VerdictCard({
    required this.result,
    required this.hindi,
    required this.strings,
  });

  final EvaluationResult result;
  final bool hindi;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final color = switch (result.verdict) {
      AnswerVerdict.correct => AppColors.correct,
      AnswerVerdict.partiallyCorrect => AppColors.partial,
      AnswerVerdict.incorrect => AppColors.incorrect,
    };
    final label = switch (result.verdict) {
      AnswerVerdict.correct => '${strings.correct} 🌟',
      AnswerVerdict.partiallyCorrect => '${strings.partial} 🌼',
      AnswerVerdict.incorrect => '${strings.incorrect} 🌱',
    };
    return Card(
      color: color.withValues(alpha: 0.12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 24, color: color)),
            const SizedBox(height: 8),
            Text('${strings.explanation}:'),
            Text(hindi ? result.explanationHi : result.explanationEn),
          ],
        ),
      ),
    );
  }
}
