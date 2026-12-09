import 'package:flutter/widgets.dart';
import 'package:campus_app/l10n/l10n.dart';

extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
