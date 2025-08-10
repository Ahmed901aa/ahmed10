import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_app/AppTehme.dart';
import 'package:test_app/settings/settings_provider.dart';
import 'package:test_app/l10n/app_localizations.dart';

class SettingTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) { 
     SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 40),
          // Language Selection
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.chooseLanguage, 
                style: TextTheme.of(context).headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: settingsProvider.isdark ? AppTheme.white : AppTheme.black,
                ),
              ),
              DropdownButton<String>(
                value: settingsProvider.locale.languageCode,
                dropdownColor: settingsProvider.isdark ? AppTheme.dark : AppTheme.white,
                style: TextStyle(
                  color: settingsProvider.isdark ? AppTheme.white : AppTheme.black,
                ),
                items: [
                  DropdownMenuItem(
                    value: 'en',
                    child: Text(
                      AppLocalizations.of(context)!.english,
                      style: TextStyle(
                        color: settingsProvider.isdark ? AppTheme.white : AppTheme.black,
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: 'ar',
                    child: Text(
                      AppLocalizations.of(context)!.arabic,
                      style: TextStyle(
                        color: settingsProvider.isdark ? AppTheme.white : AppTheme.black,
                      ),
                    ),
                  ),
                ],
                onChanged: (String? newLanguage) {
                  if (newLanguage != null) {
                    settingsProvider.changeLanguage(newLanguage);
                  }
                },
              ),
            ],
          ),
          SizedBox(height: 30),
          // Theme Selection
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.mode, 
                style: TextTheme.of(context).headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: settingsProvider.isdark ? AppTheme.white : AppTheme.black,
                ),
              ),
              Switch(
                value: settingsProvider.themeMode ==ThemeMode.dark, 
                onChanged: (isDark) =>
                 settingsProvider.ChnageTheme(isDark?ThemeMode.dark :ThemeMode.light),
                 activeTrackColor: AppTheme.green,
                 inactiveTrackColor: AppTheme.white, 
                ),
            ],
          ),

        ],
      ),
    );
  }
}