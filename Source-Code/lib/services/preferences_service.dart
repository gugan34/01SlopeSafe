import 'package:shared_preferences/shared_preferences.dart';

/// Local persistence helper for app launch and onboarding state.
abstract final class PreferencesService {
  static const String _onboardingKey = 'has_completed_onboarding';
  static const String _savedTermsKey = 'saved_glossary_terms';
  static const String _savedGuidesKey = 'saved_landslide_guides';
  static const String _completedTopicsKey = 'completed_learning_topics';
  static const String _quizScoresKey = 'quiz_score_history';
  static const String _reminderEnabledKey = 'daily_reminder_enabled';
  static const String _reminderHourKey = 'daily_reminder_hour';
  static const String _reminderMinuteKey = 'daily_reminder_minute';
  static const String _learnerNameKey = 'learner_name';
  static const String _learnerLocationKey = 'learner_location';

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

  static Future<bool> isDailyReminderEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_reminderEnabledKey) ?? false;
  }

  static Future<void> setDailyReminder({
    required bool enabled,
    int? hour,
    int? minute,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reminderEnabledKey, enabled);
    if (hour != null) await prefs.setInt(_reminderHourKey, hour);
    if (minute != null) await prefs.setInt(_reminderMinuteKey, minute);
  }

  static Future<(int, int)> getDailyReminderTime() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      prefs.getInt(_reminderHourKey) ?? 8,
      prefs.getInt(_reminderMinuteKey) ?? 30,
    );
  }

  static Future<(String, String)> getLearnerProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      prefs.getString(_learnerNameKey) ?? 'SlopeSafe Learner',
      prefs.getString(_learnerLocationKey) ?? 'Add your area',
    );
  }

  static Future<void> saveLearnerProfile({
    required String name,
    required String location,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_learnerNameKey, name.trim());
    await prefs.setString(_learnerLocationKey, location.trim());
  }
}
