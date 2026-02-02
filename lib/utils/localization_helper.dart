import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/locale_provider.dart';
import '../l10n/app_localizations.dart';

// Extension to easily access localizations
extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n {
    return Provider.of<LocaleProvider>(this, listen: false).localizations;
  }

  LocaleProvider get localeProvider {
    return Provider.of<LocaleProvider>(this, listen: false);
  }
}
