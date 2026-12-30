/// Persisted learner progress stored locally per child profile via
/// shared_preferences (stars, completions, streak, weak topics, weekly log,
/// and Ask AI recent questions).
class UserProgress {
  final String selectedClass;
  final Set<String> completedTopicIds;
  final int totalStars;
  final Map<String, String> completedAtIso;
  final int currentStreak;
  final int bestStreak;
  final String? lastStudyDateYmd;
  final Map<String, int> wrongAttemptsByTopic;
  final Map<String, int> dailyActivityCounts;
  final List<String> recentQuestions;

  const UserProgress({
    required this.selectedClass,
    required this.completedTopicIds,
    required this.totalStars,
    required this.completedAtIso,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.lastStudyDateYmd,
    this.wrongAttemptsByTopic = const {},
    this.dailyActivityCounts = const {},
    this.recentQuestions = const [],
  });

  factory UserProgress.initial({String selectedClass = 'Class 1'}) {
    return UserProgress(
      selectedClass: selectedClass,
      completedTopicIds: const {},
      totalStars: 0,
      completedAtIso: const {},
      currentStreak: 0,
      bestStreak: 0,
      lastStudyDateYmd: null,
      wrongAttemptsByTopic: const {},
      dailyActivityCounts: const {},
      recentQuestions: const [],
    );
  }

  bool isTopicCompleted(String topicId) => completedTopicIds.contains(topicId);

  UserProgress copyWith({
    String? selectedClass,
    Set<String>? completedTopicIds,
    int? totalStars,
    Map<String, String>? completedAtIso,
    int? currentStreak,
    int? bestStreak,
    String? lastStudyDateYmd,
    bool clearLastStudyDate = false,
    Map<String, int>? wrongAttemptsByTopic,
    Map<String, int>? dailyActivityCounts,
    List<String>? recentQuestions,
  }) {
    return UserProgress(
      selectedClass: selectedClass ?? this.selectedClass,
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      totalStars: totalStars ?? this.totalStars,
      completedAtIso: completedAtIso ?? this.completedAtIso,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      lastStudyDateYmd: clearLastStudyDate
          ? null
          : (lastStudyDateYmd ?? this.lastStudyDateYmd),
      wrongAttemptsByTopic: wrongAttemptsByTopic ?? this.wrongAttemptsByTopic,
      dailyActivityCounts: dailyActivityCounts ?? this.dailyActivityCounts,
      recentQuestions: recentQuestions ?? this.recentQuestions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedClass': selectedClass,
      'completedTopicIds': completedTopicIds.toList(),
      'totalStars': totalStars,
      'completedAtIso': completedAtIso,
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'lastStudyDateYmd': lastStudyDateYmd,
      'wrongAttemptsByTopic': wrongAttemptsByTopic,
      'dailyActivityCounts': dailyActivityCounts,
      'recentQuestions': recentQuestions,
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    final rawIds = json['completedTopicIds'];
    final ids = rawIds is List
        ? rawIds.map((e) => e.toString()).toSet()
        : <String>{};

    final rawDates = json['completedAtIso'];
    final dates = <String, String>{};
    if (rawDates is Map) {
      rawDates.forEach((k, v) {
        dates[k.toString()] = v.toString();
      });
    }

    final rawWrong = json['wrongAttemptsByTopic'];
    final wrong = <String, int>{};
    if (rawWrong is Map) {
      rawWrong.forEach((k, v) {
        final parsed = v is int ? v : int.tryParse(v.toString()) ?? 0;
        if (parsed > 0) wrong[k.toString()] = parsed;
      });
    }

    final rawDaily = json['dailyActivityCounts'];
    final daily = <String, int>{};
    if (rawDaily is Map) {
      rawDaily.forEach((k, v) {
        final parsed = v is int ? v : int.tryParse(v.toString()) ?? 0;
        if (parsed > 0) daily[k.toString()] = parsed;
      });
    }

    final rawRecent = json['recentQuestions'];
    final recent = rawRecent is List
        ? rawRecent
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList()
        : <String>[];

    final cls = json['selectedClass']?.toString() ?? 'Class 1';
    final starsVal = json['totalStars'];
    final stars = starsVal is int
        ? starsVal
        : int.tryParse(starsVal?.toString() ?? '') ?? ids.length;
    final streakVal = json['currentStreak'];
    final streak = streakVal is int
        ? streakVal
        : int.tryParse(streakVal?.toString() ?? '') ?? 0;
    final bestVal = json['bestStreak'];
    final best = bestVal is int
        ? bestVal
        : int.tryParse(bestVal?.toString() ?? '') ?? streak;

    return UserProgress(
      selectedClass: (cls == 'UKG' || cls == 'Class 1') ? cls : 'Class 1',
      completedTopicIds: ids,
      totalStars: stars,
      completedAtIso: dates,
      currentStreak: streak,
      bestStreak: best,
      lastStudyDateYmd: json['lastStudyDateYmd']?.toString(),
      wrongAttemptsByTopic: wrong,
      dailyActivityCounts: daily,
      recentQuestions: recent,
    );
  }
}
