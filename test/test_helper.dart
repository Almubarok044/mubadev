import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InMemoryAssetLoader extends AssetLoader {
  static Map<String, dynamic> enData = {};
  static Map<String, dynamic> idData = {};

  const InMemoryAssetLoader();

  static Future<void> loadFiles() async {
    final enFile = File('assets/translations/en.json');
    if (await enFile.exists()) {
      enData = json.decode(await enFile.readAsString()) as Map<String, dynamic>;
    }
    final idFile = File('assets/translations/id.json');
    if (await idFile.exists()) {
      idData = json.decode(await idFile.readAsString()) as Map<String, dynamic>;
    }
  }

  @override
  Future<Map<String, dynamic>> load(String fullPath, Locale locale) {
    if (locale.languageCode == 'id') {
      return Future.value(idData);
    }
    return Future.value(enData);
  }
}

Future<void> setupLocalizationForTesting() async {
  SharedPreferences.setMockInitialValues({});
  EasyLocalization.logger.enableLevels = [];
  await InMemoryAssetLoader.loadFiles();
  await EasyLocalization.ensureInitialized();
}

Widget createLocalizedTestWidget({
  required Widget child,
  Locale locale = const Locale('en'),
}) {
  return EasyLocalization(
    path: 'assets/translations',
    supportedLocales: const [Locale('en'), Locale('id')],
    fallbackLocale: const Locale('en'),
    startLocale: locale,
    useOnlyLangCode: true,
    assetLoader: const InMemoryAssetLoader(),
    child: Builder(
      builder: (context) {
        return MaterialApp(
          locale: EasyLocalization.of(context)!.locale,
          supportedLocales: EasyLocalization.of(context)!.supportedLocales,
          localizationsDelegates: EasyLocalization.of(context)!.delegates,
          home: child,
        );
      },
    ),
  );
}
