import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/chapter.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class ChapterReaderScreen extends ConsumerStatefulWidget {
  const ChapterReaderScreen({super.key, required this.chapterId});

  final String chapterId;

  @override
  ConsumerState<ChapterReaderScreen> createState() => _ChapterReaderScreenState();
}

class _ChapterReaderScreenState extends ConsumerState<ChapterReaderScreen> {
  Chapter? _chapter;
  bool _loading = true;
  bool _playing = false;
  final _startedAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final chapter = await ref
        .read(contentRepositoryProvider)
        .fetchChapter(widget.chapterId);
    setState(() {
      _chapter = chapter;
      _loading = false;
    });
  }

  Future<void> _play() async {
    final chapter = _chapter;
    if (chapter == null) return;
    final hindi = ref.read(hindiProvider);
    setState(() => _playing = true);
    await ref.read(ttsControllerProvider).speak(chapter.content(hindi), hindi: hindi);
    if (mounted) setState(() => _playing = false);
  }

  Future<void> _pause() async {
    await ref.read(ttsControllerProvider).pause();
    setState(() => _playing = false);
  }

  Future<void> _replay() async {
    await ref.read(ttsControllerProvider).stop();
    await _play();
  }

  @override
  Widget build(BuildContext context) {
    final hindi = ref.watch(hindiProvider);
    final s = AppStrings.of(hindi);
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final chapter = _chapter;
    if (chapter == null) {
      return Scaffold(body: Center(child: Text(s.chapters)));
    }

    return Scaffold(
      body: CartoonBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      iconSize: 32,
                      onPressed: () => context.go('/student'),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    Expanded(
                      child: Text(
                        chapter.title(hindi),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: SingleChildScrollView(
                    child: SpeechBubble(text: chapter.content(hindi)),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: BigKidButton(
                        label: s.play,
                        icon: Icons.play_arrow_rounded,
                        color: AppColors.leaf,
                        onPressed: _playing ? null : _play,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: BigKidButton(
                        label: s.pause,
                        icon: Icons.pause_rounded,
                        color: AppColors.grape,
                        onPressed: _playing ? _pause : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: BigKidButton(
                        label: s.replay,
                        icon: Icons.replay_rounded,
                        color: AppColors.blossom,
                        onPressed: _replay,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                BigKidButton(
                  label: s.startQuestions,
                  icon: Icons.quiz_rounded,
                  color: AppColors.soil,
                  onPressed: () {
                    final elapsed =
                        DateTime.now().difference(_startedAt).inSeconds;
                    context.go(
                      '/student/chapter/${widget.chapterId}/quiz?listen=$elapsed',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
