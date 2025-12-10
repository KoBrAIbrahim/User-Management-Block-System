// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'User Management';

  @override
  String get users => 'Users';

  @override
  String get blockedUsers => 'Blocked Users';

  @override
  String get searchUsers => 'Search users...';

  @override
  String get blockUser => 'Block User';

  @override
  String get unblockUser => 'Unblock User';

  @override
  String get confirmBlock => 'Confirm Block';

  @override
  String get confirmUnblock => 'Confirm Unblock';

  @override
  String get blockUserMessage => 'Are you sure you want to block this user?';

  @override
  String get unblockUserMessage =>
      'Are you sure you want to unblock this user?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get email => 'Email';

  @override
  String get loading => 'Loading...';

  @override
  String get noUsers => 'No users found';

  @override
  String get noBlockedUsers => 'No blocked users';

  @override
  String get error => 'Error';

  @override
  String get errorLoadingUsers => 'Failed to load users. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get userBlocked => 'User blocked successfully';

  @override
  String get userUnblocked => 'User unblocked successfully';

  @override
  String get settings => 'Settings';

  @override
  String get theme => 'Theme';

  @override
  String get language => 'Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get systemMode => 'System Default';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';
}
