import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _themeKey = 'is_dark_theme';
  static const String _languageKey = 'app_language';
  static const String _lastLoginKey = 'last_login';

  Future<void> saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  Future<bool> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }

  Future<void> saveLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();

    if (lang != 'uk' && lang != 'en') {
      throw ArgumentError('Language must be "uk" or "en"');
    }

    await prefs.setString(_languageKey, lang);
  }

  Future<String> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageKey) ?? 'uk';
  }

  Future<void> saveLastLogin(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    final isoString = date.toIso8601String();
    await prefs.setString(_lastLoginKey, isoString);
  }

  Future<DateTime?> loadLastLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final dateString = prefs.getString(_lastLoginKey);

    if (dateString == null) return null;

    try {
      return DateTime.parse(dateString);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}