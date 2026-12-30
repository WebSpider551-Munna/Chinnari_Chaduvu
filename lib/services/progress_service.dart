import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/stickers.dart';
import '../data/topics.dart';
import '../models/profile.dart';
import '../models/progress.dart';
import '../models/topic.dart';
import 'sound_service.dart';
import 'tts_service.dart';

/// Persists multi-child local profiles, per-profile stars/streaks/weak topics/
/// weekly activity/Ask AI history, and family audio/voice/AI settings via
/// shared_preferences.
class ProgressService extends ChangeNotifier {
  // Legacy v1.0–v1.2 single-profile keys (migrated automatically on init)
  static const String _keySelectedClass = 'cc_selected_class';
  static const String _keyCompletedIds = 'cc_completed_topic_ids';
  static const String _keyTotalStars = 'cc_total_stars';
  static const String _keyCompletedAt = 'cc_completed_at_map';
  static const String _keyStreak = 'cc_current_streak';
  static const String _keyBestStreak = 'cc_best_streak';
  static const String _keyLastStudyDate = 'cc_last_study_ymd';

  // Global family settings
  static const String _keySoundEnabled = 'cc_sound_enabled';
  static const String _keyVoiceLang = 'cc_voice_lang';
  static const String _keySpeechSlow = 'cc_speech_slow';
  static const String _keyAutoRead = 'cc_auto_read';
  static const String _keyOnlineAiEnabled = 'cc_online_ai_enabled';
  static const String _keyOnlineAiProxyUrl = 'cc_online_ai_proxy_url';

  // v1.3 multi-child profile keys
  static const String _keyProfiles = 'cc_profiles_v1';
  static const String _keyActiveProfileId = 'cc_active_profile_id_v1';
  static const String _keyProgressByProfile = 'cc_progress_by_profile_v1';

  static const int maxRecentQuestions = 8;

  SharedPreferences? _prefs;
  List<ChildProfile> _profiles = [ChildProfile.defaultProfile()];
  String _activeProfileId = 'default_buddy';
  Map<String, UserProgress> _progressByProfile = {};

  bool _soundEnabled = true;
  String _voiceLanguage = TtsService.langTelugu;
  bool _speechSlow = false;
  bool _autoRead = false;
  bool _onlineAiEnabled = false;
  String _onlineAiProxyUrl = '';

  List<ChildProfile> get profiles => List.unmodifiable(_profiles);
  String get activeProfileId => _activeProfileId;

  ChildProfile get activeProfile {
    return _profiles.firstWhere(
      (p) => p.id == _activeProfileId,
      orElse: () => _profiles.first,
    );
  }

  UserProgress get progress =>
      _progressByProfile[_activeProfileId] ??
      UserProgress.initial(selectedClass: activeProfile.defaultClass);

  String get selectedClass => progress.selectedClass;
  int get totalStars => progress.totalStars;
  int get currentStreak => progress.currentStreak;
  int get bestStreak => progress.bestStreak;
  String? get lastStudyDateYmd => progress.lastStudyDateYmd;
  Set<String> get completedTopicIds => progress.completedTopicIds;
  Map<String, int> get wrongAttemptsByTopic => progress.wrongAttemptsByTopic;
  Map<String, int> get dailyActivityCounts => progress.dailyActivityCounts;
  List<String> get recentQuestions => progress.recentQuestions;

  bool get soundEnabled => _soundEnabled;
  String get voiceLanguage => _voiceLanguage;
  bool get speechSlow => _speechSlow;
  bool get autoRead => _autoRead;
  bool get onlineAiEnabled => _onlineAiEnabled;
  String get onlineAiProxyUrl => _onlineAiProxyUrl;

  bool isCompleted(String topicId) => progress.isTopicCompleted(topicId);

  bool get studiedToday => progress.lastStudyDateYmd == formatYmd(DateTime.now());

  static String formatYmd(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d';
  }

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    _soundEnabled = _prefs?.getBool(_keySoundEnabled) ?? true;
    final savedLang = _prefs?.getString(_keyVoiceLang);
    _voiceLanguage = (savedLang == TtsService.langTelugu ||
            savedLang == TtsService.langEnglish)
        ? savedLang!
        : TtsService.langTelugu;
    _speechSlow = _prefs?.getBool(_keySpeechSlow) ?? false;
    _autoRead = _prefs?.getBool(_keyAutoRead) ?? false;
    _onlineAiEnabled = _prefs?.getBool(_keyOnlineAiEnabled) ?? false;
    _onlineAiProxyUrl = _prefs?.getString(_keyOnlineAiProxyUrl)?.trim() ?? '';

    SoundService.instance.setEnabled(_soundEnabled);
    TtsService.instance.applySettings(
      preferredLanguage: _voiceLanguage,
      isSlow: _speechSlow,
      isMuted: !_soundEnabled,
    );

    final rawProfiles = _prefs?.getString(_keyProfiles);
    final rawProgressMap = _prefs?.getString(_keyProgressByProfile);

    if (rawProfiles != null && rawProfiles.isNotEmpty) {
      _profiles = _decodeProfiles(rawProfiles);
      _progressByProfile = _decodeProgressMap(rawProgressMap);
      final savedActive = _prefs?.getString(_keyActiveProfileId);
      if (savedActive != null && _profiles.any((p) => p.id == savedActive)) {
        _activeProfileId = savedActive;
      } else {
        _activeProfileId = _profiles.first.id;
      }
      // Ensure active profile has an entry and check streak expiration.
      _progressByProfile.putIfAbsent(
        _activeProfileId,
        () => UserProgress.initial(selectedClass: activeProfile.defaultClass),
      );
      _expireStaleStreaks();
    } else {
      // Seamless migration from v1.0–v1.2 single-profile keys.
      final migrated = _migrateLegacyProgress();
      final defaultProf = ChildProfile.defaultProfile(
        defaultClass: migrated.selectedClass,
      );
      _profiles = [defaultProf];
      _activeProfileId = defaultProf.id;
      _progressByProfile = {defaultProf.id: migrated};
      await _persistProfilesAndProgress();
    }

    notifyListeners();
  }

  List<ChildProfile> _decodeProfiles(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List && decoded.isNotEmpty) {
        final list = <ChildProfile>[];
        for (final item in decoded) {
          if (item is Map) {
            list.add(
              ChildProfile.fromJson(Map<String, dynamic>.from(item)),
            );
          }
        }
        if (list.isNotEmpty) return list;
      }
    } catch (_) {}
    return [ChildProfile.defaultProfile()];
  }

  Map<String, UserProgress> _decodeProgressMap(String? raw) {
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        final map = <String, UserProgress>{};
        decoded.forEach((k, v) {
          if (v is Map) {
            map[k.toString()] =
                UserProgress.fromJson(Map<String, dynamic>.from(v));
          }
        });
        return map;
      }
    } catch (_) {}
    return {};
  }

  UserProgress _migrateLegacyProgress() {
    final savedClass = _prefs?.getString(_keySelectedClass);
    final savedIds = _prefs?.getStringList(_keyCompletedIds) ?? const [];
    final savedStars = _prefs?.getInt(_keyTotalStars) ?? savedIds.length;
    final rawMap = _prefs?.getString(_keyCompletedAt);
    final savedStreak = _prefs?.getInt(_keyStreak) ?? 0;
    final savedBest = _prefs?.getInt(_keyBestStreak) ?? savedStreak;
    final savedLastDate = _prefs?.getString(_keyLastStudyDate);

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

    int effectiveStreak = savedStreak;
    if (savedLastDate != null && savedLastDate.isNotEmpty) {
      final todayYmd = formatYmd(DateTime.now());
      final yesterdayYmd =
          formatYmd(DateTime.now().subtract(const Duration(days: 1)));
      if (savedLastDate != todayYmd && savedLastDate != yesterdayYmd) {
        effectiveStreak = 0;
      }
    }

    return UserProgress(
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
  }

  void _expireStaleStreaks() {
    final todayYmd = formatYmd(DateTime.now());
    final yesterdayYmd =
        formatYmd(DateTime.now().subtract(const Duration(days: 1)));
    final updated = <String, UserProgress>{};
    _progressByProfile.forEach((id, p) {
      final last = p.lastStudyDateYmd;
      if (last != null &&
          last.isNotEmpty &&
          last != todayYmd &&
          last != yesterdayYmd &&
          p.currentStreak > 0) {
        updated[id] = p.copyWith(currentStreak: 0);
      } else {
        updated[id] = p;
      }
    });
    _progressByProfile = updated;
  }

  Future<void> _persistProfilesAndProgress() async {
    await _prefs?.setString(
      _keyProfiles,
      jsonEncode(_profiles.map((p) => p.toJson()).toList()),
    );
    await _prefs?.setString(_keyActiveProfileId, _activeProfileId);
    await _prefs?.setString(
      _keyProgressByProfile,
      jsonEncode(
        _progressByProfile.map((k, v) => MapEntry(k, v.toJson())),
      ),
    );
  }

  void _setActiveProgress(UserProgress next) {
    _progressByProfile = {..._progressByProfile, _activeProfileId: next};
  }

  // ---------------------------------------------------------------------------
  // Multi-child profile management
  // ---------------------------------------------------------------------------

  Future<void> switchProfile(String profileId) async {
    if (_activeProfileId == profileId) return;
    if (!_profiles.any((p) => p.id == profileId)) return;
    _activeProfileId = profileId;
    _progressByProfile.putIfAbsent(
      profileId,
      () => UserProgress.initial(selectedClass: activeProfile.defaultClass),
    );
    notifyListeners();
    await _prefs?.setString(_keyActiveProfileId, _activeProfileId);
  }

  Future<ChildProfile> addProfile({
    required String name,
    required String avatarEmoji,
    required String defaultClass,
  }) async {
    final trimmed = name.trim().isEmpty ? 'Buddy' : name.trim();
    final safeClass =
        (defaultClass == ClassLevels.ukg || defaultClass == ClassLevels.class1)
            ? defaultClass
            : ClassLevels.class1;
    final id = 'buddy_${DateTime.now().microsecondsSinceEpoch}';
    final profile = ChildProfile(
      id: id,
      name: trimmed,
      avatarEmoji: avatarEmoji.isEmpty ? '🦁' : avatarEmoji,
      defaultClass: safeClass,
    );
    _profiles = [..._profiles, profile];
    _progressByProfile = {
      ..._progressByProfile,
      id: UserProgress.initial(selectedClass: safeClass),
    };
    _activeProfileId = id;
    notifyListeners();
    await _persistProfilesAndProgress();
    return profile;
  }

  Future<bool> deleteProfile(String profileId) async {
    if (_profiles.length <= 1) return false;
    final exists = _profiles.any((p) => p.id == profileId);
    if (!exists) return false;

    _profiles = _profiles.where((p) => p.id != profileId).toList();
    final nextMap = {..._progressByProfile}..remove(profileId);
    _progressByProfile = nextMap;
    if (_activeProfileId == profileId) {
      _activeProfileId = _profiles.first.id;
    }
    notifyListeners();
    await _persistProfilesAndProgress();
    return true;
  }

  // ---------------------------------------------------------------------------
  // Family audio, voice, auto-read & optional online AI proxy settings
  // ---------------------------------------------------------------------------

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

  Future<void> setOnlineAiConfig({
    required bool enabled,
    required String proxyUrl,
  }) async {
    _onlineAiEnabled = enabled;
    _onlineAiProxyUrl = proxyUrl.trim();
    notifyListeners();
    await _prefs?.setBool(_keyOnlineAiEnabled, _onlineAiEnabled);
    await _prefs?.setString(_keyOnlineAiProxyUrl, _onlineAiProxyUrl);
  }

  // ---------------------------------------------------------------------------
  // Active child learning progress, streaks, weak topics & recent questions
  // ---------------------------------------------------------------------------

  Future<void> setSelectedClass(String classLevel) async {
    final current = progress;
    if (current.selectedClass == classLevel) return;
    _setActiveProgress(current.copyWith(selectedClass: classLevel));
    notifyListeners();
    await _persistProfilesAndProgress();
  }

  /// Updates today's daily study streak (1 lesson/quiz a day = 🔥 streak)
  /// and increments today's activity counter for the weekly summary chart.
  Future<void> recordDailyActivity({
    DateTime? now,
    bool countAsQuiz = false,
  }) async {
    final today = now ?? DateTime.now();
    final todayYmd = formatYmd(today);
    final yesterdayYmd = formatYmd(today.subtract(const Duration(days: 1)));

    final current = progress;
    int nextStreak = current.currentStreak;
    int nextBest = current.bestStreak;
    if (current.lastStudyDateYmd != todayYmd) {
      nextStreak = current.lastStudyDateYmd == yesterdayYmd
          ? current.currentStreak + 1
          : 1;
      nextBest = nextStreak > current.bestStreak ? nextStreak : current.bestStreak;
    }

    final nextDaily = {...current.dailyActivityCounts};
    if (countAsQuiz) {
      nextDaily[todayYmd] = (nextDaily[todayYmd] ?? 0) + 1;
    }

    _setActiveProgress(
      current.copyWith(
        currentStreak: nextStreak,
        bestStreak: nextBest,
        lastStudyDateYmd: todayYmd,
        dailyActivityCounts: nextDaily,
      ),
    );
    notifyListeners();
    await _persistProfilesAndProgress();
  }

  /// Records a wrong attempt on [topicId] so Parent Insights can surface
  /// weak topics that need gentle revision.
  Future<void> recordWrongAttempt(String topicId) async {
    final current = progress;
    final nextWrong = {...current.wrongAttemptsByTopic};
    nextWrong[topicId] = (nextWrong[topicId] ?? 0) + 1;
    _setActiveProgress(current.copyWith(wrongAttemptsByTopic: nextWrong));
    notifyListeners();
    await _persistProfilesAndProgress();
  }

  /// Saves a recent Ask AI question for quick one-tap replay.
  Future<void> addRecentQuestion(String rawQuery) async {
    final q = rawQuery.trim();
    if (q.isEmpty) return;
    final current = progress;
    final next = [
      q,
      ...current.recentQuestions.where(
        (item) => item.toLowerCase() != q.toLowerCase(),
      ),
    ].take(maxRecentQuestions).toList();
    _setActiveProgress(current.copyWith(recentQuestions: next));
    notifyListeners();
    await _persistProfilesAndProgress();
  }

  Future<void> clearRecentQuestions() async {
    final current = progress;
    if (current.recentQuestions.isEmpty) return;
    _setActiveProgress(current.copyWith(recentQuestions: const []));
    notifyListeners();
    await _persistProfilesAndProgress();
  }

  /// Marks a topic complete, records daily streak + weekly quiz activity, and
  /// awards 1 star if not completed yet. Returns `true` when a new star earned.
  Future<bool> markTopicCompleted(String topicId, {DateTime? now}) async {
    final ts = now ?? DateTime.now();
    await recordDailyActivity(now: ts, countAsQuiz: true);

    final current = progress;
    final alreadyCompleted = current.completedTopicIds.contains(topicId);
    if (alreadyCompleted) return false;

    final updatedIds = {...current.completedTopicIds, topicId};
    final updatedDates = {
      ...current.completedAtIso,
      topicId: ts.toIso8601String(),
    };
    final updatedStars = current.totalStars + 1;

    _setActiveProgress(
      current.copyWith(
        completedTopicIds: updatedIds,
        totalStars: updatedStars,
        completedAtIso: updatedDates,
      ),
    );
    notifyListeners();
    await _persistProfilesAndProgress();
    return true;
  }

  /// Resets the currently active child profile's progress only.
  Future<void> resetAllProgress() async {
    _setActiveProgress(
      UserProgress.initial(selectedClass: activeProfile.defaultClass),
    );
    notifyListeners();
    await _persistProfilesAndProgress();
  }

  // ---------------------------------------------------------------------------
  // Parent weekly insights & export summary
  // ---------------------------------------------------------------------------

  /// Returns the last 7 calendar days (`oldest -> today`) with quiz counts.
  List<MapEntry<String, int>> last7DaysActivity({DateTime? now}) {
    final today = now ?? DateTime.now();
    final counts = progress.dailyActivityCounts;
    final list = <MapEntry<String, int>>[];
    for (int offset = 6; offset >= 0; offset--) {
      final day = today.subtract(Duration(days: offset));
      final ymd = formatYmd(day);
      list.add(MapEntry(ymd, counts[ymd] ?? 0));
    }
    return list;
  }

  int quizzesThisWeek({DateTime? now}) {
    return last7DaysActivity(now: now).fold(0, (sum, e) => sum + e.value);
  }

  int activeDaysThisWeek({DateTime? now}) {
    return last7DaysActivity(now: now).where((e) => e.value > 0).length;
  }

  /// Returns up to [limit] topics with the highest wrong-attempt counts.
  List<Topic> weakTopics({int limit = 3}) {
    final wrongMap = progress.wrongAttemptsByTopic;
    if (wrongMap.isEmpty) return const [];
    final entries = wrongMap.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final result = <Topic>[];
    for (final e in entries) {
      final matches = allTopics.where((t) => t.id == e.key);
      if (matches.isNotEmpty) {
        result.add(matches.first);
      }
      if (result.length >= limit) break;
    }
    return result;
  }

  /// Generates a clean shareable plain-text progress report for parents.
  String buildParentSummaryReport({DateTime? now}) {
    final ts = now ?? DateTime.now();
    final profile = activeProfile;
    final total = allTopics.length;
    final done = progress.completedTopicIds.length;
    final pct = total == 0 ? 0 : ((done / total) * 100).round();
    final stickers = unlockedStickersFor(progress.totalStars).length;
    final weekQuizzes = quizzesThisWeek(now: ts);
    final weekDays = activeDaysThisWeek(now: ts);
    final weak = weakTopics(limit: 3);

    final buf = StringBuffer()
      ..writeln('Study Buddy — Weekly Progress Summary (${formatYmd(ts)})')
      ..writeln('Child: ${profile.avatarEmoji} ${profile.name} (${progress.selectedClass})')
      ..writeln('Stars: ${progress.totalStars} | Stickers: $stickers/${allStickers.length}')
      ..writeln('Streak: ${progress.currentStreak} day(s) (Best: ${progress.bestStreak})')
      ..writeln('Completed Topics: $done/$total ($pct%)')
      ..writeln('Last 7 Days: $weekQuizzes quiz(zes) across $weekDays/7 active day(s)')
      ..writeln()
      ..writeln('Subject Breakdown:');

    for (final subject in appSubjects) {
      final list = allTopics.where((t) => t.subject == subject.name).toList();
      final sDone =
          list.where((t) => progress.completedTopicIds.contains(t.id)).length;
      buf.writeln('- ${subject.name}: $sDone/${list.length}');
    }

    if (weak.isNotEmpty) {
      buf.writeln();
      buf.writeln('Topics to Practice Next:');
      for (final topic in weak) {
        final count = progress.wrongAttemptsByTopic[topic.id] ?? 0;
        buf.writeln('- ${topic.titleEn} ($count retry/retries)');
      }
    }

    return buf.toString().trim();
  }
}
