import 'package:flutter/material.dart';
import '../services/settings_service.dart';
import '../l10n/app_localizations.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDark;
  final Function(bool) onThemeChanged;

  final String language;
  final Function(String) onLanguageChanged;

  final SettingsService settingsService;

  const SettingsScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
    required this.language,
    required this.onLanguageChanged,
    required this.settingsService,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  DateTime? _lastLogin;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final last = await widget.settingsService.loadLastLogin();
    setState(() {
      _lastLogin = last;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              title: Text(l10n.darkTheme),
              value: widget.isDark,
              onChanged: widget.onThemeChanged,
            ),

            const SizedBox(height: 12),

            Text(l10n.language),

            DropdownButton<String>(
              value: widget.language,
              items: [
                DropdownMenuItem(
                  value: 'uk',
                  child: Text(l10n.ukrainian),
                ),
                DropdownMenuItem(
                  value: 'en',
                  child: Text(l10n.english),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  widget.onLanguageChanged(value);
                }
              },
            ),

            const SizedBox(height: 12),

            Text(
              _lastLogin == null
                  ? '${l10n.lastLogin}: ${l10n.never}'
                  : '${l10n.lastLogin}: ${_lastLogin!.toIso8601String()}',
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () async {
                final now = DateTime.now();
                await widget.settingsService.saveLastLogin(now);
                setState(() => _lastLogin = now);
              },
              child: Text(l10n.saveLoginTime),
            ),

            ElevatedButton(
              onPressed: () async {
                await widget.settingsService.clearAll();
                setState(() => _lastLogin = null);
                widget.onThemeChanged(false);
              },
              child: Text(l10n.clearAll),
            ),
          ],
        ),
      ),
    );
  }
}