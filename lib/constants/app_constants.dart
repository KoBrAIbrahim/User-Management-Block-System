/// App Constants
class AppConstants {
  AppConstants._();

  // API Configuration
  static const String baseUrl = 'https://reqres.in/api';
  static const int pageSize = 10;
  static const Duration apiTimeout = Duration(seconds: 30);

  // Firebase Storage
  static const String firebaseStorageBucket =
      'gs://technical-assignment-a487e.firebasestorage.app';
  static const String usersImagePath = 'users/';

  // Storage Keys
  static const String blockedUsersKey = 'blocked_users';
  static const String themeKey = 'theme_mode';
  static const String localeKey = 'locale';

  // Pagination
  static const int initialPage = 1;
  static const double scrollThreshold = 0.8;

  // Animation Durations
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration normalDuration = Duration(milliseconds: 300);
  static const Duration longDuration = Duration(milliseconds: 500);

  // Sizes
  static const double borderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  static const double cardElevation = 2.0;
  static const double iconSize = 24.0;
  static const double avatarSize = 50.0;
}
