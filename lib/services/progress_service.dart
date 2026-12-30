import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/progress.dart';
import '../models/topic.dart';
import 'sound_service.dart';
import 'tts_service.dart';

/// Persists stars, selected class, completed topics, daily streak, auto-read,
/// and voice/sound settings via shared_preferences.
class ProgressService extends ChangeNotifier {
  static const String _keySelectedClass = 'cc_selected_class';
  static const String _keyCompletedIds = 'cc_completed_topic_ids';
  static const String _keyTotalStars = 'cc_total_stars';
  static const String _keyCompletedAt = 'cc_completed_at_map';
  static const String _keySoundEnabled = 'cc_sound_enabled';
  static const String _keyVoiceLang = 'cc_voice_lang';
  static const String _keySpeechSlow = 'cc_speech_slow';
  static const String _keyAutoRead = 'cc_auto_read';
  static const String _keyStreak = 'cc_current_streak';
  static const String _keyBestStreak = 'cc_best_streak';
  static const String _keyLastStudyDate = 'cc_last_study_ymd';

  SharedPreferences? _prefs;
  UserProgress _progress = UserProgress.initial();
  bool _soundEnabled = true;
  String _voiceLanguage = TtsService.langTelugu;
  bool _speechSlow = false;
  bool _autoRead = false;

  UserProgress get progress => _progress;
  String get selectedClass => _progress.selectedClass;
  int get totalStars => _progress.totalStars;
  int get currentStreak => _progress.currentStreak;
  int get bestStreak => _progress.bestStreak;
  String? get lastStudyDateYmd => _progress.lastStudyDateYmd;
  Set<String> get completedTopicIds => _progress.completedTopicIds;
  bool get soundEnabled => _soundEnabled;
  String get voiceLanguage => _voiceLanguage;
  bool get speechSlow => _speechSlow;
  bool get autoRead => _autoRead;

  bool isCompleted(String topicId) => _progress.isTopicCompleted(topicId);

  bool get studiedToday => _progress.lastStudyDateYmd == _formatYmd(DateTime.now());

  static String _formatYmd(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d';
  }

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final savedClass = _prefs?.getString(_keySelectedClass);
    final savedIds = _prefs?.getStringList(_keyCompletedIds) ?? const [];
    final savedStars = _prefs?.getInt(_keyTotalStars) ?? savedIds.length;
    final rawMap = _prefs?.getString(_keyCompletedAt);
    final savedStreak = _prefs?.getInt(_keyStreak) ?? 0;
    final savedBest = _prefs?.getInt(_keyBestStreak) ?? savedStreak;
    final savedLastDate = _prefs?.getString(_keyLastStudyDate);

    _soundEnabled = _prefs?.getBool(_keySoundEnabled) ?? true;
    final savedLang = _prefs?.getString(_keyVoiceLang);
    _voiceLanguage = (savedLang == TtsService.langTelugu ||
            savedLang == TtsService.langEnglish)
        ? savedLang!
        : TtsService.langTelugu;
    _speechSlow = _prefs?.getBool(_keySpeechSlow) ?? false;
    _autoRead = _prefs?.getBool(_keyAutoRead) ?? false;

    SoundService.instance.setEnabled(_soundEnabled);
    TtsService.instance.applySettings(
      preferredLanguage: _voiceLanguage,
      isSlow: _speechSlow,
      isMuted: !_soundEnabled,
    );

    Map<String, String> completedAt = {};
    if (rawMap != null && rawMap.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawMap);
        if (decoded is Map<String, dynamic>) {
          completedAt = decoded.map(
            (key, value) => MapEntry(key, value.toString()),
          );
        }
      } catch (_) {
        completedAt = {};
      }
    }

    // Check if streak expired (missed more than 1 full day).
    int effectiveStreak = savedStreak;
    if (savedLastDate != null && savedLastDate.isNotEmpty) {
      final todayYmd = _formatYmd(DateTime.now());
      final yesterdayYmd =
          _formatYmd(DateTime.now().subtract(const Duration(days: 1)));
      if (savedLastDate != todayYmd && savedLastDate != yesterdayYmd) {
        effectiveStreak = 0;
      }
    }

    _progress = UserProgress(
      selectedClass: (savedClass == ClassLevels.ukg ||
              savedClass == ClassLevels.class1)
          ? savedClass!
          : ClassLevels.class1,
      completedTopicIds: savedIds.toSet(),
      totalStars: savedStars,
      completedAtIso: completedAt,
      currentStreak: effectiveStreak,
      bestStreak: savedBest,
      lastStudyDateYmd: savedLastDate,
    );
    notifyListeners();
  }

  Future<void> setSoundEnabled(bool enabled) async {
    if (_soundEnabled == enabled) return;
    _soundEnabled = enabled;
    SoundService.instance.setEnabled(enabled);
    await TtsService.instance.setMuted(!enabled);
    notifyListeners();
    await _prefs?.setBool(_keySoundEnabled, enabled);
  }

  Future<void> setVoiceLanguage(String lang) async {
    if (_voiceLanguage == lang) return;
    _voiceLanguage = lang;
    await TtsService.instance.setPreferredLanguage(lang);
    notifyListeners();
    await _prefs?.setString(_keyVoiceLang, lang);
  }

  Future<void> setSpeechSlow(bool slow) async {
    if (_speechSlow == slow) return;
    _speechSlow = slow;
    await TtsService.instance.setSlowMode(slow);
    notifyListeners();
    await _prefs?.setBool(_keySpeechSlow, slow);
  }

  Future<void> setAutoRead(bool autoRead) async {
    if (_autoRead == autoRead) return;
    _autoRead = autoRead;
    notifyListeners();
    await _prefs?.setBool(_keyAutoRead, autoRead);
  }

  Future<void> setSelectedClass(String classLevel) async {
    if (_progress.selectedClass == classLevel) return;
    _progress = _progress.copyWith(selectedClass: classLevel);
    notifyListeners();
    await _prefs?.setString(_keySelectedClass, classLevel);
  }

  /// Updates today's daily study streak (1 lesson/quiz a day = 🔥 streak).
  Future<void> recordDailyActivity({DateTime? now}) async {
    final today = now ?? DateTime.now();
    final todayYmd = _formatYmd(today);
    final yesterdayYmd = _formatYmd(today.subtract(const Duration(days: 1)));

    if (_progress.lastStudyDateYmd == todayYmd) {
      return; // Already counted today.
    }

    final int nextStreak = _progress.lastStudyDateYmd == yesterdayYmd
        ? _progress.currentStreak + 1
        : 1;
    final int nextBest =
        nextStreak > _progress.bestStreak ? nextStreak : _progress.bestStreak;

    _progress = _progress.copyWith(
      currentStreak: nextStreak,
      bestStreak: nextBest,
      lastStudyDateYmd: todayYmd,
    );
    notifyListeners();

    await _prefs?.setInt(_keyStreak, nextStreak);
    await _prefs?.setInt(_keyBestStreak, nextBest);
    await _prefs?.setString(_keyLastStudyDate, todayYmd);
  }

  /// Marks a topic complete, records daily streak, and awards 1 star if new.
  /// Returns `true` when a brand-new star was earned.
  Future<bool> markTopicCompleted(String topicId) async {
    await recordDailyActivity();

    final alreadyCompleted = _progress.completedTopicIds.contains(topicId);
    if (alreadyCompleted) return false;

    final updatedIds = {..._progress.completedTopicIds, topicId};
    final updatedDates = {
      ..._progress.completedAtIso,
      topicId: DateTime.now().toIso8601String(),
    };
    final updatedStars = _progress.totalStars + 1;

    _progress = _progress.copyWith(
      completedTopicIds: updatedIds,
      totalStars: updatedStars,
      completedAtIso: updatedDates,
    );
    notifyListeners();

    await _prefs?.setStringList(_keyCompletedIds, updatedIds.toList());
    await _prefs?.setInt(_keyTotalStars, updatedStars);
    await _prefs?.setString(_keyCompletedAt, jsonEncode(updatedDates));
    return true;
  }

  Future<void> resetAllProgress() async {
    _progress = _progress.copyWith(
      completedTopicIds: {},
      totalStars: 0,
      completedAtIso: {},
      currentStreak: 0,
      bestStreak: 0,
      lastStudyDateYmd: null,
    );
    notifyListeners();

    await _prefs?.remove(_keyCompletedIds);
    await _prefs?.remove(_keyTotalStars);
    await _prefs?.remove(_keyCompletedAt);
    await _prefs?.remove(_keyStreak);
    await _prefs?.remove(_keyBestStreak);
    await _prefs?.remove(_keyLastStudyDate);
  }
}
