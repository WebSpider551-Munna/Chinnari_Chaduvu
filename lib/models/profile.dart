/// Local offline learner profile so siblings on one family phone each keep
/// separate stars, completed topics, daily streaks, and practice insights.
class ChildProfile {
  final String id;
  final String name;
  final String avatarEmoji;
  final String defaultClass;

  static const List<String> avatarChoices = [
    '🦁',
    '🐯',
    '🐼',
    '🐰',
    '🦊',
    '🦋',
    '🚀',
    '🌟',
  ];

  const ChildProfile({
    required this.id,
    required this.name,
    required this.avatarEmoji,
    required this.defaultClass,
  });

  factory ChildProfile.defaultProfile({String defaultClass = 'Class 1'}) {
    return ChildProfile(
      id: 'default_buddy',
      name: 'Little Buddy',
      avatarEmoji: '🦁',
      defaultClass: defaultClass,
    );
  }

  ChildProfile copyWith({
    String? id,
    String? name,
    String? avatarEmoji,
    String? defaultClass,
  }) {
    return ChildProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      defaultClass: defaultClass ?? this.defaultClass,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatarEmoji': avatarEmoji,
      'defaultClass': defaultClass,
    };
  }

  factory ChildProfile.fromJson(Map<String, dynamic> json) {
    final avatar = json['avatarEmoji']?.toString() ?? '🦁';
    final cls = json['defaultClass']?.toString() ?? 'Class 1';
    return ChildProfile(
      id: json['id']?.toString() ?? 'default_buddy',
      name: (json['name']?.toString().trim().isNotEmpty ?? false)
          ? json['name'].toString().trim()
          : 'Little Buddy',
      avatarEmoji: avatar.isEmpty ? '🦁' : avatar,
      defaultClass: (cls == 'UKG' || cls == 'Class 1') ? cls : 'Class 1',
    );
  }
}
