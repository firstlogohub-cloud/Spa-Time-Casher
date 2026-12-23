import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The Cairo license must ship with the app (SIL OFL 1.1, condition 2). This
/// adds it to the licenses Flutter lists.
void registerCairoLicense() {
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(const ['Cairo'], text);
  });
}
