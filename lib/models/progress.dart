/// Persisted learner progress stored locally via shared_preferences.
class UserProgress {
  final String selectedClass;
  final Set<String> completedTopicIds;
  final int totalStars;
  final Map<String, String> completedAtIso;
  final int currentStreak;
  final int bestStreak;
  final String? lastStudyDateYmd;

  const UserProgress({
    required this.selectedClass,
    required this.completedTopicIds,
    required this.totalStars,
    required this.completedAtIso,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.lastStudyDateYmd,
  });

  factory UserProgress.initial() {
    return const UserProgress(
      selectedClass: 'Class 1',
      completedTopicIds: {},
      totalStars: 0,
      completedAtIso: {},
      currentStreak: 0,
      bestStreak: 0,
      lastStudyDateYmd: null,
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
  }) {
    return UserProgress(
      selectedClass: selectedClass ?? this.selectedClass,
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      totalStars: totalStars ?? this.totalStars,
      completedAtIso: completedAtIso ?? this.completedAtIso,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      lastStudyDateYmd: lastStudyDateYmd ?? this.lastStudyDateYmd,
    );
  }
}
