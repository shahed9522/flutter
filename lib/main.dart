import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app.dart';

import 'package:flutter_web_plugins/url_strategy.dart';

import 'app/core/storage/app_storage.dart';

Future<void> main() async {
  // To remove # from URL path in  WEB
  usePathUrlStrategy();

  // Storage
  await AppStorage.getInstance().init();

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
