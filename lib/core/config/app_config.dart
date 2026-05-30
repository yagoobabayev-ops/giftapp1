import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  const AppConfig._();

  static String get openAiApiKey => dotenv.env['OPENAI_API_KEY'] ?? '';

  static String get openAiModel => dotenv.env['OPENAI_MODEL'] ?? 'gpt-5.5';

  static String get revenueCatApiKey {
    if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      return dotenv.env['REVENUECAT_IOS_API_KEY'] ?? '';
    }

    return dotenv.env['REVENUECAT_ANDROID_API_KEY'] ?? '';
  }
}
