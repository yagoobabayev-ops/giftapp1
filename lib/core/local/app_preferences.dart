import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  const AppPreferences(this._preferences);

  static const _onboardingSeenKey = 'onboarding_seen';

  final SharedPreferences _preferences;

  bool get hasSeenOnboarding =>
      _preferences.getBool(_onboardingSeenKey) ?? false;

  Future<void> setOnboardingSeen() async {
    await _preferences.setBool(_onboardingSeenKey, true);
  }
}
