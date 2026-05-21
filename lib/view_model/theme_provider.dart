import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ThemeProvider extends ChangeNotifier with WidgetsBindingObserver {

  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;
  final Box settingsBox = Hive.box('settings');

  ThemeProvider() {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangePlatformBrightness() {
    final savedTheme = settingsBox.get('theme');
    if (savedTheme != null && savedTheme != 'system') return;
    notifyListeners();
  }

  Future<void> initTheme() async {
    final savedTheme = settingsBox.get('theme');

    if (savedTheme != null) {
      switch (savedTheme) {
        case 'light':
          _themeMode = ThemeMode.light;
          break;

        case 'dark':
          _themeMode = ThemeMode.dark;
          break;

        default:
          _themeMode = ThemeMode.system;
      }
    } else {
      _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode) async {
    _themeMode = mode;

    String value = 'system';

    if (mode == ThemeMode.light) {
      value = 'light';
    } else if (mode == ThemeMode.dark) {
      value = 'dark';
    }
    await settingsBox.put('theme', value);
    notifyListeners();
  }

  bool get isDarkMode {
    if (_themeMode == ThemeMode.dark) return true;

    if (_themeMode == ThemeMode.light) return false;

    // System mode
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;

    return brightness == Brightness.dark;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
