/// User model for all user types (child, parent, educator, teacher)
class UserModel {
  final String uid;
  final String name;
  final String email;
  final String? phone;
  final String? photoUrl;
  final String role; // child, parent, educator, teacher
  final String preferredLanguage;
  final UserSettings settings;
  final DateTime createdAt;
  final DateTime lastLoginAt;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.phone,
    this.photoUrl,
    required this.role,
    required this.preferredLanguage,
    required this.settings,
    required this.createdAt,
    required this.lastLoginAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      photoUrl: map['photoUrl'],
      role: map['role'] ?? 'child',
      preferredLanguage: map['preferredLanguage'] ?? 'hi',
      settings: UserSettings.fromMap(map['settings'] ?? {}),
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      lastLoginAt:
          DateTime.tryParse(map['lastLoginAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'photoUrl': photoUrl,
      'role': role,
      'preferredLanguage': preferredLanguage,
      'settings': settings.toMap(),
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? photoUrl,
    String? role,
    String? preferredLanguage,
    UserSettings? settings,
    DateTime? lastLoginAt,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      settings: settings ?? this.settings,
      createdAt: createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }
}

/// User accessibility & display settings
class UserSettings {
  final String fontFamily;
  final double fontSizeScale;
  final double letterSpacing;
  final double wordSpacing;
  final double lineHeight;
  final String colorOverlay;
  final String theme; // light, dark, sepia
  final double ttsSpeed;
  final String ttsVoice;
  final bool hapticFeedback;
  final bool soundEffects;
  final bool backgroundMusic;

  const UserSettings({
    this.fontFamily = 'NotoSans',
    this.fontSizeScale = 1.0,
    this.letterSpacing = 0.0,
    this.wordSpacing = 0.0,
    this.lineHeight = 1.5,
    this.colorOverlay = 'none',
    this.theme = 'light',
    this.ttsSpeed = 1.0,
    this.ttsVoice = 'default',
    this.hapticFeedback = true,
    this.soundEffects = true,
    this.backgroundMusic = false,
  });

  factory UserSettings.fromMap(Map<String, dynamic> map) {
    return UserSettings(
      fontFamily: map['fontFamily'] ?? 'NotoSans',
      fontSizeScale: (map['fontSizeScale'] ?? 1.0).toDouble(),
      letterSpacing: (map['letterSpacing'] ?? 0.0).toDouble(),
      wordSpacing: (map['wordSpacing'] ?? 0.0).toDouble(),
      lineHeight: (map['lineHeight'] ?? 1.5).toDouble(),
      colorOverlay: map['colorOverlay'] ?? 'none',
      theme: map['theme'] ?? 'light',
      ttsSpeed: (map['ttsSpeed'] ?? 1.0).toDouble(),
      ttsVoice: map['ttsVoice'] ?? 'default',
      hapticFeedback: map['hapticFeedback'] ?? true,
      soundEffects: map['soundEffects'] ?? true,
      backgroundMusic: map['backgroundMusic'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fontFamily': fontFamily,
      'fontSizeScale': fontSizeScale,
      'letterSpacing': letterSpacing,
      'wordSpacing': wordSpacing,
      'lineHeight': lineHeight,
      'colorOverlay': colorOverlay,
      'theme': theme,
      'ttsSpeed': ttsSpeed,
      'ttsVoice': ttsVoice,
      'hapticFeedback': hapticFeedback,
      'soundEffects': soundEffects,
      'backgroundMusic': backgroundMusic,
    };
  }

  UserSettings copyWith({
    String? fontFamily,
    double? fontSizeScale,
    double? letterSpacing,
    double? wordSpacing,
    double? lineHeight,
    String? colorOverlay,
    String? theme,
    double? ttsSpeed,
    String? ttsVoice,
    bool? hapticFeedback,
    bool? soundEffects,
    bool? backgroundMusic,
  }) {
    return UserSettings(
      fontFamily: fontFamily ?? this.fontFamily,
      fontSizeScale: fontSizeScale ?? this.fontSizeScale,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      wordSpacing: wordSpacing ?? this.wordSpacing,
      lineHeight: lineHeight ?? this.lineHeight,
      colorOverlay: colorOverlay ?? this.colorOverlay,
      theme: theme ?? this.theme,
      ttsSpeed: ttsSpeed ?? this.ttsSpeed,
      ttsVoice: ttsVoice ?? this.ttsVoice,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      soundEffects: soundEffects ?? this.soundEffects,
      backgroundMusic: backgroundMusic ?? this.backgroundMusic,
    );
  }
}

/// Child profile model
class ChildProfile {
  final String id;
  final String name;
  final int age;
  final String grade;
  final String parentId;
  final String? teacherId;
  final String preferredLanguage;
  final UserSettings settings;
  final ChildProgress progress;
  final DateTime createdAt;

  const ChildProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.grade,
    required this.parentId,
    this.teacherId,
    required this.preferredLanguage,
    required this.settings,
    required this.progress,
    required this.createdAt,
  });

  factory ChildProfile.fromMap(Map<String, dynamic> map) {
    return ChildProfile(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      age: map['age'] ?? 6,
      grade: map['grade'] ?? '1',
      parentId: map['parentId'] ?? '',
      teacherId: map['teacherId'],
      preferredLanguage: map['preferredLanguage'] ?? 'hi',
      settings: UserSettings.fromMap(map['settings'] ?? {}),
      progress: ChildProgress.fromMap(map['progress'] ?? {}),
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'grade': grade,
      'parentId': parentId,
      'teacherId': teacherId,
      'preferredLanguage': preferredLanguage,
      'settings': settings.toMap(),
      'progress': progress.toMap(),
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

/// Child learning progress
class ChildProgress {
  final int totalXp;
  final int level;
  final int streakDays;
  final DateTime? lastActiveDate;
  final ModuleProgress reading;
  final ModuleProgress phonics;
  final ModuleProgress writing;
  final ModuleProgress vocabulary;
  final List<String> earnedBadges;
  final int completedQuests;

  const ChildProgress({
    this.totalXp = 0,
    this.level = 1,
    this.streakDays = 0,
    this.lastActiveDate,
    this.reading = const ModuleProgress(),
    this.phonics = const ModuleProgress(),
    this.writing = const ModuleProgress(),
    this.vocabulary = const ModuleProgress(),
    this.earnedBadges = const [],
    this.completedQuests = 0,
  });

  factory ChildProgress.fromMap(Map<String, dynamic> map) {
    return ChildProgress(
      totalXp: map['totalXp'] ?? 0,
      level: map['level'] ?? 1,
      streakDays: map['streakDays'] ?? 0,
      lastActiveDate: DateTime.tryParse(map['lastActiveDate'] ?? ''),
      reading: ModuleProgress.fromMap(map['reading'] ?? {}),
      phonics: ModuleProgress.fromMap(map['phonics'] ?? {}),
      writing: ModuleProgress.fromMap(map['writing'] ?? {}),
      vocabulary: ModuleProgress.fromMap(map['vocabulary'] ?? {}),
      earnedBadges: List<String>.from(map['earnedBadges'] ?? []),
      completedQuests: map['completedQuests'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'totalXp': totalXp,
      'level': level,
      'streakDays': streakDays,
      'lastActiveDate': lastActiveDate?.toIso8601String(),
      'reading': reading.toMap(),
      'phonics': phonics.toMap(),
      'writing': writing.toMap(),
      'vocabulary': vocabulary.toMap(),
      'earnedBadges': earnedBadges,
      'completedQuests': completedQuests,
    };
  }
}

/// Progress within a single module
class ModuleProgress {
  final int level;
  final int xp;
  final double accuracy;
  final int completedLessons;
  final int totalLessons;
  final List<String> completedLessonIds;

  const ModuleProgress({
    this.level = 1,
    this.xp = 0,
    this.accuracy = 0.0,
    this.completedLessons = 0,
    this.totalLessons = 0,
    this.completedLessonIds = const [],
  });

  double get progressPercent =>
      totalLessons > 0 ? completedLessons / totalLessons : 0.0;

  factory ModuleProgress.fromMap(Map<String, dynamic> map) {
    return ModuleProgress(
      level: map['level'] ?? 1,
      xp: map['xp'] ?? 0,
      accuracy: (map['accuracy'] ?? 0.0).toDouble(),
      completedLessons: map['completedLessons'] ?? 0,
      totalLessons: map['totalLessons'] ?? 0,
      completedLessonIds: List<String>.from(map['completedLessonIds'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'level': level,
      'xp': xp,
      'accuracy': accuracy,
      'completedLessons': completedLessons,
      'totalLessons': totalLessons,
      'completedLessonIds': completedLessonIds,
    };
  }
}

/// Teacher profile model
class TeacherProfile {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? photoUrl;
  final String specialization;
  final List<String> languagesSpoken;
  final List<String> assignedChildIds;
  final double rating;
  final int totalSessions;
  final bool isAvailable;
  final List<String> availableSlots;
  final DateTime createdAt;

  const TeacherProfile({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.photoUrl,
    required this.specialization,
    required this.languagesSpoken,
    required this.assignedChildIds,
    this.rating = 5.0,
    this.totalSessions = 0,
    this.isAvailable = true,
    required this.availableSlots,
    required this.createdAt,
  });

  factory TeacherProfile.fromMap(Map<String, dynamic> map) {
    return TeacherProfile(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      photoUrl: map['photoUrl'],
      specialization: map['specialization'] ?? 'General',
      languagesSpoken: List<String>.from(map['languagesSpoken'] ?? []),
      assignedChildIds: List<String>.from(map['assignedChildIds'] ?? []),
      rating: (map['rating'] ?? 5.0).toDouble(),
      totalSessions: map['totalSessions'] ?? 0,
      isAvailable: map['isAvailable'] ?? true,
      availableSlots: List<String>.from(map['availableSlots'] ?? []),
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'photoUrl': photoUrl,
      'specialization': specialization,
      'languagesSpoken': languagesSpoken,
      'assignedChildIds': assignedChildIds,
      'rating': rating,
      'totalSessions': totalSessions,
      'isAvailable': isAvailable,
      'availableSlots': availableSlots,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

/// Lesson model
class LessonModel {
  final String id;
  final String title;
  final String description;
  final String type; // reading, phonics, writing, vocabulary
  final String language;
  final int difficulty;
  final int estimatedMinutes;
  final int xpReward;
  final Map<String, dynamic> content;
  final List<String> tags;

  const LessonModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.language,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.xpReward,
    required this.content,
    this.tags = const [],
  });

  factory LessonModel.fromMap(Map<String, dynamic> map) {
    return LessonModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      type: map['type'] ?? 'reading',
      language: map['language'] ?? 'hi',
      difficulty: map['difficulty'] ?? 1,
      estimatedMinutes: map['estimatedMinutes'] ?? 5,
      xpReward: map['xpReward'] ?? 50,
      content: Map<String, dynamic>.from(map['content'] ?? {}),
      tags: List<String>.from(map['tags'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'language': language,
      'difficulty': difficulty,
      'estimatedMinutes': estimatedMinutes,
      'xpReward': xpReward,
      'content': content,
      'tags': tags,
    };
  }
}

/// Quest model
class QuestModel {
  final String id;
  final String title;
  final String description;
  final String narrative;
  final int chapter;
  final List<String> lessonIds;
  final int requiredLevel;
  final int xpReward;
  final String? badgeReward;
  final String? unlockableReward;

  const QuestModel({
    required this.id,
    required this.title,
    required this.description,
    required this.narrative,
    required this.chapter,
    required this.lessonIds,
    required this.requiredLevel,
    required this.xpReward,
    this.badgeReward,
    this.unlockableReward,
  });

  factory QuestModel.fromMap(Map<String, dynamic> map) {
    return QuestModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      narrative: map['narrative'] ?? '',
      chapter: map['chapter'] ?? 1,
      lessonIds: List<String>.from(map['lessonIds'] ?? []),
      requiredLevel: map['requiredLevel'] ?? 1,
      xpReward: map['xpReward'] ?? 100,
      badgeReward: map['badgeReward'],
      unlockableReward: map['unlockableReward'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'narrative': narrative,
      'chapter': chapter,
      'lessonIds': lessonIds,
      'requiredLevel': requiredLevel,
      'xpReward': xpReward,
      'badgeReward': badgeReward,
      'unlockableReward': unlockableReward,
    };
  }
}

/// Achievement / Badge model
class AchievementModel {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String type; // streak, accuracy, completion, special
  final int threshold;
  final int xpReward;

  const AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.type,
    required this.threshold,
    required this.xpReward,
  });

  factory AchievementModel.fromMap(Map<String, dynamic> map) {
    return AchievementModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      icon: map['icon'] ?? '🏆',
      type: map['type'] ?? 'completion',
      threshold: map['threshold'] ?? 1,
      xpReward: map['xpReward'] ?? 50,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'type': type,
      'threshold': threshold,
      'xpReward': xpReward,
    };
  }
}
