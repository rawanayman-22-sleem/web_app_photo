import 'package:flutter/material.dart';
import 'package:hive/hive.dart';


class LanguageProvider extends ChangeNotifier with WidgetsBindingObserver {

  Locale _locale = const Locale('en');  // Default lang
  Locale get locale => _locale;  // all widgets lis change
  final Box settingsBox = Hive.box('settings');

  LanguageProvider() {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {   // show lang device if not found save lang
      _syncWithDeviceLanguage();
    }
  }

  Future<void> initLanguage() async {
    final savedLang = settingsBox.get('lang');

    if (savedLang != null) {
      _locale = Locale(savedLang);
    } else {
      final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale; // show lang device

      _locale = Locale(deviceLocale.languageCode); // no choose lang , choose device lang
    }
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    await settingsBox.put('lang', locale.languageCode);
    notifyListeners();
  }

  void _syncWithDeviceLanguage() {
    final savedLang = settingsBox.get('lang'); // if user choose lang so not change any thing

    if (savedLang != null) return;
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    final newLocale = Locale(deviceLocale.languageCode);

    if (newLocale != _locale) {
      _locale = newLocale;
      notifyListeners();
    }
  }

  @override
  void dispose() {      // stop monitoring  device
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}