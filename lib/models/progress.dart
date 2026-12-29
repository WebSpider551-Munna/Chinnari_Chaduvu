/// Persisted learner progress stored locally via shared_preferences.
class UserProgress {
  final String selectedClass;
  final Set<String> completedTopicIds;
  final int totalStars;
  final Map<String, String> completedAtIso;

  const UserProgress({
    required this.selectedClass,
    required this.completedTopicIds,
    required this.totalStars,
    required this.completedAtIso,
  });

  factory UserProgress.initial() {
    return const UserProgress(
      selectedClass: 'Class 1',
      completedTopicIds: {},
      totalStars: 0,
      completedAtIso: {},
    );
  }

  bool isTopicCompleted(String topicId) => completedTopicIds.contains(topicId);

  UserProgress copyWith({
    String? selectedClass,
    Set<String>? completedTopicIds,
    int? totalStars,
    Map<String, String>? completedAtIso,
  }) {
    return UserProgress(
      selectedClass: selectedClass ?? this.selectedClass,
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      totalStars: totalStars ?? this.totalStars,
      completedAtIso: completedAtIso ?? this.completedAtIso,
    );
  }
}
