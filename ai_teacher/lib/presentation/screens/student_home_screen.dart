import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/chapter.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class StudentHomeScreen extends ConsumerWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(ref.watch(hindiProvider));
    final hindi = ref.watch(hindiProvider);
    final session = ref.watch(sessionProvider);
    final chapters = ref.watch(chaptersProvider);

    return Scaffold(
      body: CartoonBackground(
        child: SafeArea(
          child: chapters.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (list) => ListView(
              padding: const EdgeInsets.all(20),
              children: [
                MascotHeader(
                  title: '${s.welcome}, ${session.user?.name ?? s.student}!',
                  subtitle: s.class1Evs,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () async {
                      await ref.read(sessionProvider.notifier).logout();
                      if (context.mounted) context.go('/');
                    },
                    child: Text(s.logout),
                  ),
                ),
                Text(s.chapters, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                ...list.map((Chapter c) => Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: const CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.grass,
                          child: Text('🌳', style: TextStyle(fontSize: 28)),
                        ),
                        title: Text(c.title(hindi), style: const TextStyle(fontSize: 22)),
                        subtitle: Text('${c.subject} · ${s.class1Evs}'),
                        trailing: const Icon(Icons.chevron_right, size: 36),
                        onTap: () => context.go('/student/chapter/${c.id}'),
                      ),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
