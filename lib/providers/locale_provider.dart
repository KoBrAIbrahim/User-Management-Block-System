import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Locale Provider
/// Manages app locale (language)
class LocaleProvider with ChangeNotifier {
  final StorageService _storageService;
  Locale _locale;

  LocaleProvider({required StorageService storageService})
    : _storageService = storageService,
      _locale = const Locale('en') {
    _loadLocale();
  }

  // ==================== Supported Locales ====================

  static const List<Locale> supportedLocales = [
    Locale('en'), // English
    Locale('ar'), // Arabic
  ];

  // ==================== Getters ====================

  Locale get locale => _locale;
  bool get isEnglish => _locale.languageCode == 'en';
  bool get isArabic => _locale.languageCode == 'ar';

  // ==================== Methods ====================

  /// Load locale from storage
  Future<void> _loadLocale() async {
    final savedLocale = _storageService.getLocale();
    if (savedLocale != null) {
      _locale = Locale(savedLocale);
      notifyListeners();
    }
  }

  /// Set locale
  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;

    _locale = locale;
    await _storageService.saveLocale(locale.languageCode);
    notifyListeners();
  }

  /// Set English locale
  Future<void> setEnglish() async {
    await setLocale(const Locale('en'));
  }

  /// Set Arabic locale
  Future<void> setArabic() async {
    await setLocale(const Locale('ar'));
  }

  /// Toggle between English and Arabic
  Future<void> toggleLocale() async {
    if (_locale.languageCode == 'en') {
      await setArabic();
    } else {
      await setEnglish();
    }
  }
}
