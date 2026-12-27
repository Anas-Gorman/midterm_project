import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Theme and language.
class SettingsProvider extends ChangeNotifier {
  bool isDark = false;

  void setDark(bool value) {
    isDark = value;
    notifyListeners();
  }

  Future<void> toggleLanguage(BuildContext context) async {
    final next = context.locale.languageCode == 'ar' ? 'en' : 'ar';
    await context.setLocale(Locale(next));
    notifyListeners();
  }
}
