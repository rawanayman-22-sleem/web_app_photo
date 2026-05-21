import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../view_model/language_provider.dart';
import '../../view_model/theme_provider.dart';


class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      backgroundColor: isDark ? Colors.blue[900] : Colors.blueAccent,

      title: Text(
        AppLocalizations.of(context)!.homeScreen,
      ),

      actions: [
        PopupMenuButton<String>(
          icon: const Icon(
            Icons.language,
            color: Colors.white,
            size: 22,
          ),

          onSelected: (value) {
            if (value == 'ar') {
              context.read<LanguageProvider>().setLocale(const Locale('ar'));
            } else {
              context.read<LanguageProvider>().setLocale(const Locale('en'));
            }
          },

          itemBuilder: (context) => const [
            PopupMenuItem(
              value: 'en',
              child: Text('English'),
            ),

            PopupMenuItem(
              value: 'ar',
              child: Text('العربية'),
            ),
          ],
        ),
        PopupMenuButton<ThemeMode>(
          icon: Icon(
            context.watch<ThemeProvider>().isDarkMode
                ? Icons.light_mode
                : Icons.dark_mode,
            color: Colors.white,
          ),

          onSelected: (value) { context.read<ThemeProvider>().setTheme(value); },

          itemBuilder: (context) => const [
            PopupMenuItem(
              value: ThemeMode.light,
              child: Text('Light'),
            ),
            PopupMenuItem(
              value: ThemeMode.dark,
              child: Text('Dark'),
            ),
            PopupMenuItem(
              value: ThemeMode.system,
              child: Text('System'),
            ),
          ],
        ),

      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}