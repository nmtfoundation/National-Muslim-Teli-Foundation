import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/enums.dart';
import '../../data/models/chapter.dart';
import '../../data/models/question.dart';
import '../../data/models/report.dart';
import '../../data/models/app_user.dart';
import '../../data/seed/demo_seed.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class AdminHomeScreen extends ConsumerStatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  ConsumerState<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends ConsumerState<AdminHomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(ref.watch(hindiProvider));
    return Scaffold(
      body: CartoonBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: MascotHeader(title: s.admin, subtitle: s.class1Evs),
              ),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: Text(s.addChapter),
                    selected: _tab == 0,
                    onSelected: (_) => setState(() => _tab = 0),
                  ),
                  ChoiceChip(
                    label: Text(s.addQuestion),
                    selected: _tab == 1,
                    onSelected: (_) => setState(() => _tab = 1),
                  ),
                  ChoiceChip(
                    label: Text(s.students),
                    selected: _tab == 2,
                    onSelected: (_) => setState(() => _tab = 2),
                  ),
                  ChoiceChip(
                    label: Text(s.report),
                    selected: _tab == 3,
                    onSelected: (_) => setState(() => _tab = 3),
                  ),
                ],
              ),
              Expanded(
                child: switch (_tab) {
                  0 => const _AddChapterForm(),
                  1 => const _AddQuestionForm(),
                  2 => const _StudentsPane(),
                  _ => const _ReportsPane(),
                },
              ),
              TextButton(
                onPressed: () async {
                  await ref.read(sessionProvider.notifier).logout();
                  if (context.mounted) context.go('/');
                },
                child: Text(s.logout),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddChapterForm extends ConsumerStatefulWidget {
  const _AddChapterForm();

  @override
  ConsumerState<_AddChapterForm> createState() => _AddChapterFormState();
}

class _AddChapterFormState extends ConsumerState<_AddChapterForm> {
  final _titleEn = TextEditingController();
  final _titleHi = TextEditingController();
  final _contentEn = TextEditingController();
  final _contentHi = TextEditingController();
  String? _message;

  @override
  void dispose() {
    _titleEn.dispose();
    _titleHi.dispose();
    _contentEn.dispose();
    _contentHi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(ref.watch(hindiProvider));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(controller: _titleEn, decoration: const InputDecoration(labelText: 'Title (EN)')),
        const SizedBox(height: 8),
        TextField(controller: _titleHi, decoration: const InputDecoration(labelText: 'शीर्षक (HI)')),
        const SizedBox(height: 8),
        TextField(
          controller: _contentEn,
          maxLines: 4,
          decoration: const InputDecoration(labelText: 'Chapter text (EN)'),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contentHi,
          maxLines: 4,
          decoration: const InputDecoration(labelText: 'पाठ (HI)'),
        ),
        const SizedBox(height: 12),
        BigKidButton(
          label: s.addChapter,
          icon: Icons.add_rounded,
          color: AppColors.leaf,
          onPressed: () async {
            await ref.read(contentRepositoryProvider).addChapter(
                  Chapter(
                    id: '',
                    subject: 'EVS',
                    classLevel: '1',
                    titleEn: _titleEn.text,
                    titleHi: _titleHi.text,
                    contentEn: _contentEn.text,
                    contentHi: _contentHi.text,
                  ),
                );
            setState(() => _message = 'Saved');
            ref.invalidate(chaptersProvider);
          },
        ),
        if (_message != null) Text(_message!),
      ],
    );
  }
}

class _AddQuestionForm extends ConsumerStatefulWidget {
  const _AddQuestionForm();

  @override
  ConsumerState<_AddQuestionForm> createState() => _AddQuestionFormState();
}

class _AddQuestionFormState extends ConsumerState<_AddQuestionForm> {
  final _promptEn = TextEditingController();
  final _promptHi = TextEditingController();
  final _expectedEn = TextEditingController();
  final _expectedHi = TextEditingController();
  QuestionType _type = QuestionType.oral;
  String? _message;

  @override
  void dispose() {
    _promptEn.dispose();
    _promptHi.dispose();
    _expectedEn.dispose();
    _expectedHi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(ref.watch(hindiProvider));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DropdownButton<QuestionType>(
          value: _type,
          isExpanded: true,
          items: QuestionType.values
              .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
              .toList(),
          onChanged: (v) => setState(() => _type = v ?? QuestionType.oral),
        ),
        TextField(controller: _promptEn, decoration: const InputDecoration(labelText: 'Prompt EN')),
        TextField(controller: _promptHi, decoration: const InputDecoration(labelText: 'प्रश्न HI')),
        TextField(controller: _expectedEn, decoration: const InputDecoration(labelText: 'Expected EN')),
        TextField(controller: _expectedHi, decoration: const InputDecoration(labelText: 'उत्तर HI')),
        const SizedBox(height: 12),
        BigKidButton(
          label: s.addQuestion,
          icon: Icons.add_task_rounded,
          color: AppColors.grape,
          onPressed: () async {
            await ref.read(contentRepositoryProvider).addQuestion(
                  Question(
                    id: '',
                    chapterId: DemoSeed.chapterId,
                    type: _type,
                    promptEn: _promptEn.text,
                    promptHi: _promptHi.text,
                    expectedAnswerEn: _expectedEn.text,
                    expectedAnswerHi: _expectedHi.text,
                    explanationEn: _expectedEn.text,
                    explanationHi: _expectedHi.text,
                  ),
                );
            setState(() => _message = 'Saved');
          },
        ),
        if (_message != null) Text(_message!),
      ],
    );
  }
}

class _StudentsPane extends ConsumerWidget {
  const _StudentsPane();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<List<AppUser>>(
      future: ref.read(progressRepositoryProvider).fetchStudents(),
      builder: (context, snap) {
        final students = snap.data ?? [];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final st in students)
              Card(
                child: ListTile(
                  leading: const Text('🧒', style: TextStyle(fontSize: 28)),
                  title: Text(st.name),
                  subtitle: Text(st.email),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ReportsPane extends ConsumerWidget {
  const _ReportsPane();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hindi = ref.watch(hindiProvider);
    return FutureBuilder<PerformanceReport>(
      future: ref.read(progressRepositoryProvider).buildReport(DemoSeed.studentId),
      builder: (context, snap) {
        final r = snap.data;
        if (r == null) return const Center(child: CircularProgressIndicator());
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                title: Text(hindi ? 'औसत अंक' : 'Average score'),
                trailing: Text('${r.scorePercent.round()}%'),
              ),
            ),
            Card(
              child: ListTile(
                title: Text(hindi ? 'पूरे पाठ' : 'Completed chapters'),
                trailing: Text('${r.completedChapterIds.length}'),
              ),
            ),
            Card(
              child: ListTile(
                title: Text(hindi ? 'कमज़ोर पाठ' : 'Weak chapters'),
                subtitle: Text(r.weakChapters.join(', ')),
              ),
            ),
          ],
        );
      },
    );
  }
}
