import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:campus_app/core/settings.dart';
import 'package:campus_app/l10n/l10n.dart';
// Imports for different Widgets, the Settingshandler over hte provider
// Settings of the App + the language selection

class LanguageSelector {
  static String labelFor(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      case 'de':
      default:
        return 'Deutsch';
    }
  }

  // to allow user the language selection
  static Future<void> show(BuildContext context) async {
    //get translation of the currently choosen language
    final l10n = AppLocalizations.of(context)!;

    final handler = Provider.of<SettingsHandler>(
      context,
      listen: false,
    );
    // saves the languagecode
    final currentLang = handler.currentSettings.languageCode;
    final selectedLang = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.settingsLanguageDialogTitle),
        //content: available languages
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //german
            ListTile(
                title: const Text('Deutsch'),
                trailing: currentLang == 'de' ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(ctx, 'de')),
            //english
            ListTile(
                title: const Text('English'),
                trailing: currentLang == 'en' ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(ctx, 'en')),
            //arab
            ListTile(
                title: const Text('العربية'),
                trailing: currentLang == 'ar' ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(ctx, 'ar')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );
    //end if cancelled or current language selected
    if (selectedLang == null || selectedLang == currentLang) return;
    //save newly selected language
    handler.currentSettings = handler.currentSettings.copyWith(
      languageCode: selectedLang,
    );
  }
}
