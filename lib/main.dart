import 'dart:async';
import 'package:flutter/material.dart';
import 'app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'app/providers/all_app_provider.dart';

void main() {
  // Run the app in a protected zone to catch errors
  runZonedGuarded(
    () async {
      // Ensure that the Flutter bindings are initialized before continuing
      WidgetsFlutterBinding.ensureInitialized();

      // Ensure that the localization resources are initialized before continuing
      await EasyLocalization.ensureInitialized();

      // Set the error handler for uncaught errors
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.dumpErrorToConsole(details);
      };

      // Set the error widget builder for uncaught errors
      ErrorWidget.builder = (FlutterErrorDetails details) {
        return Center(
          child: Text(
            "Something went wrong 😢",
            style: TextStyle(color: Colors.red, fontSize: 16),
          ),
        );
      };

      // Set the supported locales and the path to the localization resources
      runApp(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'assets/translations',
          fallbackLocale: const Locale('en'),
          child: UncontrolledProviderScope(
            container: globalContainer,
            child: App(),
          ),
        ),
      );
    },
    // Handle uncaught errors
    (error, stack) {
      print("Uncaught async error: $error");
      print(stack);
    },
  );
}