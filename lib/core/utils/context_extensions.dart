import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/settings/application/settings_controller.dart';
import '../../l10n/generated/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension MotionRef on WidgetRef {
  /// True when the user asked for less motion, in the app or the OS.
  bool reduceMotion(BuildContext context) =>
      watch(settingsControllerProvider.select((s) => s.reduceMotion)) ||
      MediaQuery.disableAnimationsOf(context);
}
