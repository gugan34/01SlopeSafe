import 'package:shared_preferences/shared_preferences.dart';

/// Local persistence helper for app launch and onboarding state.
abstract final class PreferencesService {
  static const String _onboardingKey = 'has_completed_onboarding';
  static const String _savedTermsKey = 'saved_glossary_terms';
  static const String _savedGuidesKey = 'saved_landslide_guides';
  static const String _completedTopicsKey = 'completed_learning_topics';
  static const String _quizScoresKey = 'quiz_score_history';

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

  static Future<Set<String>> getSavedGuides() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_savedGuidesKey) ?? const []).toSet();
  }

  static Future<bool> toggleSavedGuide(String guideId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = (prefs.getStringList(_savedGuidesKey) ?? const []).toSet();
    final isNowSaved = !current.contains(guideId);
    if (isNowSaved) {
      current.add(guideId);
    } else {
      current.remove(guideId);
    }
    await prefs.setStringList(_savedGuidesKey, current.toList());
    return isNowSaved;
  }

  static Future<Set<String>> getCompletedTopics() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedTopicsKey) ?? const []).toSet();
  }

  static Future<void> markTopicCompleted(String topicId) async {
    final prefs = await SharedPreferences.getInstance();
    final current =
        (prefs.getStringList(_completedTopicsKey) ?? const []).toSet();
    if (current.add(topicId)) {
      await prefs.setStringList(_completedTopicsKey, current.toList());
    }
  }

  static Future<List<int>> getQuizScores() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_quizScoresKey) ?? const [];
    return raw.map((e) => int.tryParse(e) ?? 0).toList();
  }

  static Future<void> recordQuizScore(int percent) async {
    final prefs = await SharedPreferences.getInstance();
    final current = (prefs.getStringList(_quizScoresKey) ?? const []).toList();
    current.add('$percent');
    await prefs.setStringList(_quizScoresKey, current);
  }
}
