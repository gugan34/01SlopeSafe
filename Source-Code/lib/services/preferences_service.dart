import 'package:shared_preferences/shared_preferences.dart';

/// Local persistence helper for app launch and onboarding state.
abstract final class PreferencesService {
  static const String _onboardingKey = 'has_completed_onboarding';
  static const String _savedTermsKey = 'saved_glossary_terms';

  static Future<bool> hasCompletedOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  static Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  static Future<Set<String>> getSavedTerms() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_savedTermsKey) ?? const []).toSet();
  }

  static Future<bool> toggleSavedTerm(String term) async {
    final prefs = await SharedPreferences.getInstance();
    final current = (prefs.getStringList(_savedTermsKey) ?? const []).toSet();
    final isNowSaved = !current.contains(term);
    if (isNowSaved) {
      current.add(term);
    } else {
      current.remove(term);
    }
    await prefs.setStringList(_savedTermsKey, current.toList());
    return isNowSaved;
  }
}
