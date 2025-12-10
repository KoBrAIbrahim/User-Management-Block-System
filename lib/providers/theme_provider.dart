import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Theme Provider
/// Manages theme mode (light/dark)
class ThemeProvider with ChangeNotifier {
  final StorageService _storageService;
  ThemeMode _themeMode;

  ThemeProvider({required StorageService storageService})
    : _storageService = storageService,
      _themeMode = ThemeMode.system {
    _loadThemeMode();
  }

  // ==================== Getters ====================

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isLightMode => _themeMode == ThemeMode.light;
  bool get isSystemMode => _themeMode == ThemeMode.system;

  // ==================== Methods ====================

  /// Load theme mode from storage
  Future<void> _loadThemeMode() async {
    final savedTheme = _storageService.getThemeMode();
    if (savedTheme != null) {
      _themeMode = _parseThemeMode(savedTheme);
      notifyListeners();
    }
  }

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    await _storageService.saveThemeMode(_themeModeToString(mode));
    notifyListeners();
  }

  /// Toggle between light and dark mode
  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.dark) {
      await setThemeMode(ThemeMode.light);
    } else {
      await setThemeMode(ThemeMode.dark);
    }
  }

  /// Parse theme mode from string
  ThemeMode _parseThemeMode(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Convert theme mode to string
  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}
