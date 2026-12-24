/// Документ users/{uid}.
class UserProfile {
  const UserProfile({
    this.name = '',
    this.about = '',
    this.weeklyGoal = defaultGoal,
  });

  static const defaultGoal = 100;

  final String name;
  final String about;
  final int weeklyGoal;

  factory UserProfile.fromMap(Map<String, dynamic>? map) => UserProfile(
        name: map?['name'] as String? ?? '',
        about: map?['about'] as String? ?? '',
        weeklyGoal: (map?['weeklyGoal'] as num?)?.toInt() ?? defaultGoal,
      );

  Map<String, dynamic> toMap() => {
        'name': name,
        'about': about,
        'weeklyGoal': weeklyGoal,
      };
}
