/// Supported Indian Languages
/// Architecture supports all 22 scheduled Indian languages
enum AppLanguage {
  english('en', 'English', 'English', 'Latin'),
  hindi('hi', 'हिन्दी', 'Hindi', 'Devanagari'),
  bengali('bn', 'বাংলা', 'Bengali', 'Bengali'),
  tamil('ta', 'தமிழ்', 'Tamil', 'Tamil'),
  telugu('te', 'తెలుగు', 'Telugu', 'Telugu'),
  marathi('mr', 'मराठी', 'Marathi', 'Devanagari'),
  gujarati('gu', 'ગુજરાતી', 'Gujarati', 'Gujarati'),
  kannada('kn', 'ಕನ್ನಡ', 'Kannada', 'Kannada'),
  malayalam('ml', 'മലയാളം', 'Malayalam', 'Malayalam'),
  odia('or', 'ଓଡ଼ିଆ', 'Odia', 'Odia'),
  punjabi('pa', 'ਪੰਜਾਬੀ', 'Punjabi', 'Gurmukhi'),
  assamese('as', 'অসমীয়া', 'Assamese', 'Bengali'),
  urdu('ur', 'اردو', 'Urdu', 'Nastaliq'),
  sanskrit('sa', 'संस्कृतम्', 'Sanskrit', 'Devanagari'),
  sindhi('sd', 'سنڌي', 'Sindhi', 'Arabic/Devanagari'),
  konkani('kok', 'कोंकणी', 'Konkani', 'Devanagari'),
  dogri('doi', 'डोगरी', 'Dogri', 'Devanagari'),
  manipuri('mni', 'মৈতৈলোন্', 'Manipuri', 'Bengali/Meetei'),
  bodo('brx', 'बड़ो', 'Bodo', 'Devanagari'),
  santali('sat', 'ᱥᱟᱱᱛᱟᱲᱤ', 'Santali', 'Ol Chiki'),
  kashmiri('ks', 'كٲشِر', 'Kashmiri', 'Arabic/Devanagari'),
  maithili('mai', 'मैथिली', 'Maithili', 'Devanagari'),
  nepali('ne', 'नेपाली', 'Nepali', 'Devanagari');

  const AppLanguage(this.code, this.nativeName, this.englishName, this.script);

  final String code;
  final String nativeName;
  final String englishName;
  final String script;
}

/// User Roles
enum UserRole {
  child('child'),
  parent('parent'),
  educator('educator'),
  teacher('teacher');

  const UserRole(this.value);
  final String value;
}

/// Learning Module Types
enum LearningModule {
  reading('reading', '📖', 'Reading Practice'),
  phonics('phonics', '🔤', 'Phonics Games'),
  writing('writing', '✍️', 'Writing & Tracing'),
  vocabulary('vocabulary', '📚', 'Vocabulary Builder');

  const LearningModule(this.id, this.emoji, this.displayName);

  final String id;
  final String emoji;
  final String displayName;
}

/// Difficulty Levels
enum DifficultyLevel {
  beginner(1, 'Beginner', '🌱'),
  easy(2, 'Easy', '🌿'),
  medium(3, 'Medium', '🌳'),
  hard(4, 'Hard', '🏔️'),
  expert(5, 'Expert', '⭐');

  const DifficultyLevel(this.level, this.displayName, this.emoji);

  final int level;
  final String displayName;
  final String emoji;
}

/// Font options for accessibility
enum FontOption {
  system('System Default', 'NotoSans'),
  openDyslexic('OpenDyslexic', 'OpenDyslexic'),
  notoSans('Noto Sans', 'NotoSans'),
  notoSansDevanagari('Noto Sans Devanagari', 'NotoSansDevanagari');

  const FontOption(this.displayName, this.fontFamily);

  final String displayName;
  final String fontFamily;
}

/// Color overlay options for reading
enum ColorOverlay {
  none('None', 0x00000000),
  cream('Cream', 0x33FFF8DC),
  blue('Blue', 0x33BBDEFB),
  green('Green', 0x33C8E6C9),
  peach('Peach', 0x33FFE0B2),
  pink('Pink', 0x33F8BBD0),
  yellow('Yellow', 0x33FFF9C4);

  const ColorOverlay(this.displayName, this.colorValue);

  final String displayName;
  final int colorValue;
}

/// App-wide constants
class AppConstants {
  AppConstants._();

  static const String appName = 'AksharSaathi';
  static const String appTagline = 'Your Reading Companion';
  static const String mascotName = 'Akshar';

  // XP Rewards
  static const int xpPerLesson = 50;
  static const int xpPerCorrectAnswer = 10;
  static const int xpBonusStreak = 25;
  static const int xpBonusPerfectScore = 100;
  static const int xpPerLevel = 500;

  // Streak
  static const int maxStreakDays = 365;

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String childrenCollection = 'children';
  static const String lessonsCollection = 'lessons';
  static const String questsCollection = 'quests';
  static const String achievementsCollection = 'achievements';
  static const String sessionsCollection = 'sessions';
  static const String teachersCollection = 'teachers';
  static const String assignmentsCollection = 'assignments';

  // Animation Durations
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animNormal = Duration(milliseconds: 350);
  static const Duration animSlow = Duration(milliseconds: 500);
  static const Duration animVerySlow = Duration(milliseconds: 800);
}
