import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Local Storage Service
/// Handles local data persistence using SharedPreferences
class StorageService {
  final SharedPreferences _prefs;

  const StorageService(this._prefs);

  /// Initialize storage service
  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  // ==================== Blocked Users ====================

  /// Get blocked user IDs
  Set<int> getBlockedUserIds() {
    final List<String>? blockedIds = _prefs.getStringList(
      AppConstants.blockedUsersKey,
    );
    if (blockedIds == null) return {};
    return blockedIds.map((id) => int.parse(id)).toSet();
  }

  /// Save blocked user IDs
  Future<bool> saveBlockedUserIds(Set<int> blockedIds) {
    final List<String> ids = blockedIds.map((id) => id.toString()).toList();
    return _prefs.setStringList(AppConstants.blockedUsersKey, ids);
  }

  /// Block a user
  Future<bool> blockUser(int userId) async {
    final blockedIds = getBlockedUserIds();
    blockedIds.add(userId);
    return saveBlockedUserIds(blockedIds);
  }

  /// Unblock a user
  Future<bool> unblockUser(int userId) async {
    final blockedIds = getBlockedUserIds();
    blockedIds.remove(userId);
    return saveBlockedUserIds(blockedIds);
  }

  /// Check if user is blocked
  bool isUserBlocked(int userId) {
    return getBlockedUserIds().contains(userId);
  }

  /// Clear all blocked users
  Future<bool> clearBlockedUsers() {
    return _prefs.remove(AppConstants.blockedUsersKey);
  }

  // ==================== Theme ====================

  /// Get saved theme mode
  /// Returns null if not set
  String? getThemeMode() {
    return _prefs.getString(AppConstants.themeKey);
  }

  /// Save theme mode
  Future<bool> saveThemeMode(String themeMode) {
    return _prefs.setString(AppConstants.themeKey, themeMode);
  }

  // ==================== Locale ====================

  /// Get saved locale
  /// Returns null if not set
  String? getLocale() {
    return _prefs.getString(AppConstants.localeKey);
  }

  /// Save locale
  Future<bool> saveLocale(String locale) {
    return _prefs.setString(AppConstants.localeKey, locale);
  }

  // ==================== General ====================

  /// Clear all data
  Future<bool> clearAll() {
    return _prefs.clear();
  }
}
