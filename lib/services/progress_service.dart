import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/progress.dart';
import '../models/topic.dart';
import 'sound_service.dart';
import 'tts_service.dart';

/// Persists stars, selected class, completed topics, and voice/sound settings.
class ProgressService extends ChangeNotifier {
  static const String _keySelectedClass = 'cc_selected_class';
  static const String _keyCompletedIds = 'cc_completed_topic_ids';
  static const String _keyTotalStars = 'cc_total_stars';
  static const String _keyCompletedAt = 'cc_completed_at_map';
  static const String _keySoundEnabled = 'cc_sound_enabled';
  static const String _keyVoiceLang = 'cc_voice_lang';
  static const String _keySpeechSlow = 'cc_speech_slow';

  SharedPreferences? _prefs;
  UserProgress _progress = UserProgress.initial();
  bool _soundEnabled = true;
  String _voiceLanguage = TtsService.langTelugu;
  bool _speechSlow = false;

  UserProgress get progress => _progress;
  String get selectedClass => _progress.selectedClass;
  int get totalStars => _progress.totalStars;
  Set<String> get completedTopicIds => _progress.completedTopicIds;
  bool get soundEnabled => _soundEnabled;
  String get voiceLanguage => _voiceLanguage;
  bool get speechSlow => _speechSlow;

  bool isCompleted(String topicId) => _progress.isTopicCompleted(topicId);

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final savedClass = _prefs?.getString(_keySelectedClass);
    final savedIds = _prefs?.getStringList(_keyCompletedIds) ?? const [];
    final savedStars = _prefs?.getInt(_keyTotalStars) ?? savedIds.length;
    final rawMap = _prefs?.getString(_keyCompletedAt);

    _soundEnabled = _prefs?.getBool(_keySoundEnabled) ?? true;
    final savedLang = _prefs?.getString(_keyVoiceLang);
    _voiceLanguage = (savedLang == TtsService.langTelugu ||
            savedLang == TtsService.langEnglish)
        ? savedLang!
        : TtsService.langTelugu;
    _speechSlow = _prefs?.getBool(_keySpeechSlow) ?? false;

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

    _progress = UserProgress(
      selectedClass: (savedClass == ClassLevels.ukg ||
              savedClass == ClassLevels.class1)
          ? savedClass!
          : ClassLevels.class1,
      completedTopicIds: savedIds.toSet(),
      totalStars: savedStars,
      completedAtIso: completedAt,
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

  Future<void> setSelectedClass(String classLevel) async {
    if (_progress.selectedClass == classLevel) return;
    _progress = _progress.copyWith(selectedClass: classLevel);
    notifyListeners();
    await _prefs?.setString(_keySelectedClass, classLevel);
  }

  /// Marks a topic complete and awards 1 star if it was not completed yet.
  /// Returns `true` when a brand-new star was earned.
  Future<bool> markTopicCompleted(String topicId) async {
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
    );
    notifyListeners();

    await _prefs?.remove(_keyCompletedIds);
    await _prefs?.remove(_keyTotalStars);
    await _prefs?.remove(_keyCompletedAt);
  }
}
