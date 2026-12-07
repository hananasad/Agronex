import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/locale_scope.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Report Flutter framework errors in one place. In later phases this is
  // where a crash-reporting or logging tool can be connected.
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    debugPrint('Flutter error: ${details.exceptionAsString()}');
  };

  // Catch errors that happen outside the Flutter framework (async code).
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    debugPrint('Unhandled error: $error');
    return true;
  };

  final localeController = await LocaleController.load();
  runApp(AgronexApp(localeController: localeController));
}
