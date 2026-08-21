import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/enums.dart';
import '../providers/app_providers.dart';
import '../widgets/kid_ui.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  UserRole _role = UserRole.student;
  final _email = TextEditingController(text: 'student@demo.com');
  final _password = TextEditingController(text: 'demo1234');
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(sessionProvider.notifier).login(
            _email.text,
            _password.text,
            _role,
          );
      if (!mounted) return;
      switch (_role) {
        case UserRole.student:
          context.go('/student');
        case UserRole.parent:
          context.go('/parent');
        case UserRole.admin:
          context.go('/admin');
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hindi = ref.watch(hindiProvider);
    final s = AppStrings.of(hindi);

    return Scaffold(
      body: CartoonBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(value: true, label: Text(s.hindi)),
                    ButtonSegment(value: false, label: Text(s.english)),
                  ],
                  selected: {hindi},
                  onSelectionChanged: (v) =>
                      ref.read(hindiProvider.notifier).state = v.first,
                ),
              ),
              const SizedBox(height: 12),
              MascotHeader(title: s.appName, subtitle: s.tagline),
              const SizedBox(height: 20),
              Text(s.chooseRole, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _RoleChip(
                    label: '🧒 ${s.student}',
                    selected: _role == UserRole.student,
                    onTap: () => setState(() {
                      _role = UserRole.student;
                      _email.text = 'student@demo.com';
                    }),
                  ),
                  _RoleChip(
                    label: '👪 ${s.parent}',
                    selected: _role == UserRole.parent,
                    onTap: () => setState(() {
                      _role = UserRole.parent;
                      _email.text = 'parent@demo.com';
                    }),
                  ),
                  _RoleChip(
                    label: '🏫 ${s.admin}',
                    selected: _role == UserRole.admin,
                    onTap: () => setState(() {
                      _role = UserRole.admin;
                      _email.text = 'admin@demo.com';
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(labelText: s.email),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: InputDecoration(labelText: s.password),
              ),
              const SizedBox(height: 16),
              if (_error != null)
                Text(_error!, style: const TextStyle(color: AppColors.incorrect)),
              BigKidButton(
                label: _busy ? '...' : s.login,
                icon: Icons.login_rounded,
                color: AppColors.leaf,
                onPressed: _busy ? null : _submit,
              ),
              const SizedBox(height: 16),
              SpeechBubble(text: '${s.demoHint}\n\n${s.noFirebase}'),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleChip extends StatelessWidget {
  const _RoleChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label, style: const TextStyle(fontSize: 18)),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.sun,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }
}
