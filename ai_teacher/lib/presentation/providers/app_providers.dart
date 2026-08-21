import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/enums.dart';
import '../../data/models/app_user.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/content_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../../data/services/elevenlabs_service.dart';
import '../../data/services/openai_service.dart';
import '../../data/services/tts_controller.dart';
import '../../data/services/whisper_service.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment();
});

final hindiProvider = StateProvider<bool>((ref) => true);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(appConfigProvider));
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository(ref.watch(appConfigProvider));
});

final progressRepositoryProvider = Provider<ProgressRepository>((ref) {
  return ProgressRepository(ref.watch(appConfigProvider));
});

final openAiServiceProvider = Provider<OpenAiService>((ref) {
  return OpenAiService(ref.watch(appConfigProvider));
});

final whisperServiceProvider = Provider<WhisperService>((ref) {
  return WhisperService(ref.watch(appConfigProvider));
});

final elevenLabsServiceProvider = Provider<ElevenLabsService>((ref) {
  return ElevenLabsService(ref.watch(appConfigProvider));
});

final ttsControllerProvider = Provider<TtsController>((ref) {
  final controller = TtsController(
    ref.watch(appConfigProvider),
    ref.watch(elevenLabsServiceProvider),
  );
  ref.onDispose(controller.dispose);
  return controller;
});

class SessionState {
  const SessionState({this.user, this.role});

  final AppUser? user;
  final UserRole? role;

  bool get isLoggedIn => user != null;
}

class SessionController extends StateNotifier<SessionState> {
  SessionController(this._auth) : super(const SessionState());

  final AuthRepository _auth;

  Future<void> login(String email, String password, UserRole role) async {
    final user = await _auth.login(email: email, password: password, role: role);
    state = SessionState(user: user, role: role);
  }

  Future<void> logout() async {
    await _auth.logout();
    state = const SessionState();
  }
}

final sessionProvider =
    StateNotifierProvider<SessionController, SessionState>((ref) {
  return SessionController(ref.watch(authRepositoryProvider));
});

final chaptersProvider = FutureProvider((ref) {
  return ref.watch(contentRepositoryProvider).fetchChapters();
});
