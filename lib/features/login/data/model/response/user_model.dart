class UserPreferences {
  final List<int> genres;
  final double minRating;
  final String releasePeriod;
  final List<String> languages;
  final bool includeAdult;
  final String sortBy;

  UserPreferences({
    this.genres = const [],
    this.minRating = 6.0,
    this.releasePeriod = 'all_time',
    this.languages = const [],
    this.includeAdult = false,
    this.sortBy = 'popularity',
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      genres:
          (json['genres'] as List<dynamic>?)?.map((e) => e as int).toList() ??
          [],
      minRating: (json['minRating'] as num?)?.toDouble() ?? 6.0,
      releasePeriod: json['releasePeriod'] as String? ?? 'all_time',
      languages:
          (json['languages'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      includeAdult: json['includeAdult'] as bool? ?? false,
      sortBy: json['sortBy'] as String? ?? 'popularity',
    );
  }

  Map<String, dynamic> toJson() => {
    'genres': genres,
    'minRating': minRating,
    'releasePeriod': releasePeriod,
    'languages': languages,
    'includeAdult': includeAdult,
    'sortBy': sortBy,
  };
}

class UserModel {
  final String id;
  final String email;
  final String name;
  final UserPreferences? preferences;
  final bool isActive;
  final String authProvider;
  final String? googleId;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.preferences,
    this.isActive = true,
    this.authProvider = 'email',
    this.googleId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      preferences: json['preferences'] != null
          ? UserPreferences.fromJson(
              json['preferences'] as Map<String, dynamic>,
            )
          : null,
      isActive: json['isActive'] as bool? ?? true,
      authProvider: json['authProvider'] as String? ?? 'email',
      googleId: json['googleId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'email': email,
    'name': name,
    'preferences': preferences?.toJson(),
    'isActive': isActive,
    'authProvider': authProvider,
    'googleId': googleId,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };
}
