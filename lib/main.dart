import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

import 'screens/settings_screen.dart';
import 'services/settings_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final SettingsService _settingsService = SettingsService();

  bool _isDark = false;
  String _language = 'uk';
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final theme = await _settingsService.loadTheme();
    final lang = await _settingsService.loadLanguage();

    setState(() {
      _isDark = theme;
      _language = lang;
      _loaded = true;
    });
  }

  void _changeTheme(bool value) async {
    await _settingsService.saveTheme(value);
    setState(() => _isDark = value);
  }

  void _changeLanguage(String lang) async {
    await _settingsService.saveLanguage(lang);
    setState(() => _language = lang);
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: _isDark ? ThemeData.dark() : ThemeData.light(),

      locale: Locale(_language),

      supportedLocales: const [
        Locale('en'),
        Locale('uk'),
      ],

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: SettingsScreen(
        isDark: _isDark,
        onThemeChanged: _changeTheme,
        language: _language,
        onLanguageChanged: _changeLanguage,
        settingsService: _settingsService,
      ),
    );
  }
}