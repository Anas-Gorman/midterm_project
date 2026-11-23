import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../main.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final isDark = MyApp.of(context).isDark;

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.language),
            title: Text('language'.tr()),
            trailing: OutlinedButton(
              onPressed: () {
                context.setLocale(Locale(isArabic ? 'en' : 'ar'));
              },
              // Shows the language you will switch TO.
              child: Text(isArabic ? 'EN' : 'ع'),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: Text('dark_mode'.tr()),
            value: isDark,
            onChanged: (value) => MyApp.of(context).setDark(value),
          ),
        ],
      ),
    );
  }
}
