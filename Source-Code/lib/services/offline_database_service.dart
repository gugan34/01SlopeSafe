import 'package:shared_preferences/shared_preferences.dart';

import '../models/daily_tip.dart';
import '../models/glossary_term.dart';
import '../models/landslide_category.dart';
import '../models/landslide_type.dart';
import '../models/real_life_example.dart';
import '../models/risk_factor.dart';
import '../models/warning_sign.dart';
import 'preferences_service.dart';

/// Unified offline-first repository for SlopeSafe learning content and user state.
///
/// Static educational content is bundled locally so every screen works with zero
/// network access, while user profile, bookmarks, progress, checklist, quiz
/// history, and settings persist across app restarts via SharedPreferences.
abstract final class OfflineDatabaseService {
  // --- Offline-first learning content ---
  static List<LandslideCategory> getCategories() => landslideCategories;
  static List<GlossaryTerm> getGlossaryTerms() => glossaryTerms;
  static List<WarningSignTopic> getWarningSigns() => warningSignTopics;
  static List<LandslideType> getLandslideTypes() => landslideTypes;
  static List<RiskFactor> getRiskFactors() => riskFactors;
  static List<RealLifeExample> getRealLifeExamples() => realLifeExamples;
  static DailyTip getTodayTip([DateTime? date]) => getDailyTip(date);

  // --- Profile ---
  static Future<(String, String)> getProfile() =>
      PreferencesService.getLearnerProfile();
  static Future<void> saveProfile({
    required String name,
    required String location,
  }) =>
      PreferencesService.saveLearnerProfile(name: name, location: location);

  // --- Bookmarks ---
  static Future<Set<String>> getSavedTerms() =>
      PreferencesService.getSavedTerms();
  static Future<bool> toggleSavedTerm(String term) =>
      PreferencesService.toggleSavedTerm(term);
  static Future<Set<String>> getSavedGuides() =>
      PreferencesService.getSavedGuides();
  static Future<bool> toggleSavedGuide(String guideId) =>
      PreferencesService.toggleSavedGuide(guideId);

  // --- Learning progress ---
  static Future<Set<String>> getCompletedTopics() =>
      PreferencesService.getCompletedTopics();
  static Future<void> markTopicCompleted(String topicId) =>
      PreferencesService.markTopicCompleted(topicId);

  // --- Quiz history ---
  static Future<List<int>> getQuizScores() => PreferencesService.getQuizScores();
  static Future<void> recordQuizScore(int percent) =>
      PreferencesService.recordQuizScore(percent);

  // --- Checklist ---
  static const String _checklistKey = 'preparedness_checklist_done';
  static Future<Set<String>> getChecklistCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_checklistKey) ?? const []).toSet();
  }

  static Future<void> saveChecklistCompleted(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, ids.toList());
  }

  // --- Diagnostics / summary ---
  static Future<Map<String, int>> getStorageSummary() async {
    final terms = await getSavedTerms();
    final guides = await getSavedGuides();
    final topics = await getCompletedTopics();
    final scores = await getQuizScores();
    final checklist = await getChecklistCompleted();
    return {
      'savedTerms': terms.length,
      'savedGuides': guides.length,
      'completedTopics': topics.length,
      'quizAttempts': scores.length,
      'checklistDone': checklist.length,
    };
  }
}
