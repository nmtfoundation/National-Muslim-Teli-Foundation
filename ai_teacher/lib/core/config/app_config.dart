class AppConfig {
  const AppConfig({
    required this.openAiApiKey,
    required this.elevenLabsApiKey,
    required this.elevenLabsVoiceId,
    required this.useFirebase,
    required this.useCloudFunctions,
    required this.functionsBaseUrl,
  });

  final String openAiApiKey;
  final String elevenLabsApiKey;
  final String elevenLabsVoiceId;
  final bool useFirebase;
  final bool useCloudFunctions;
  final String functionsBaseUrl;

  bool get hasOpenAi => openAiApiKey.isNotEmpty;
  bool get hasElevenLabs => elevenLabsApiKey.isNotEmpty;

  factory AppConfig.fromEnvironment() {
    return const AppConfig(
      openAiApiKey: String.fromEnvironment('OPENAI_API_KEY'),
      elevenLabsApiKey: String.fromEnvironment('ELEVENLABS_API_KEY'),
      elevenLabsVoiceId: String.fromEnvironment(
        'ELEVENLABS_VOICE_ID',
        defaultValue: 'JBFqnCBsd6RMkjVDRZzb',
      ),
      useFirebase: bool.fromEnvironment('USE_FIREBASE', defaultValue: false),
      useCloudFunctions: bool.fromEnvironment(
        'USE_CLOUD_FUNCTIONS',
        defaultValue: false,
      ),
      functionsBaseUrl: String.fromEnvironment('FUNCTIONS_BASE_URL'),
    );
  }
}
