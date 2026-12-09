import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import 'app.dart';
import 'core/services/key_value_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _registerFontLicenses();

  final store = await PrefsKeyValueStore.create();

  runApp(
    ProviderScope(
      overrides: <Override>[keyValueStoreProvider.overrideWithValue(store)],
      child: const MarbleApp(),
    ),
  );
}

void _registerFontLicenses() {
  for (final family in <String>['Fredoka', 'Nunito']) {
    LicenseRegistry.addLicense(() async* {
      final text = await rootBundle.loadString('assets/fonts/OFL-$family.txt');
      yield LicenseEntryWithLineBreaks(<String>[family], text);
    });
  }
}
