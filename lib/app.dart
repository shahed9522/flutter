import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

// import 'app/core/themes/providers/theme_data_provider.dart';
// import 'app/core/themes/providers/theme_mode_provider.dart';
// import 'app/core/themes/themes_data/theme01/theme_data_01_dark.dart';
// import 'app/core/themes/themes_data/theme01/theme_data_01_light.dart';
import 'app/routing/app_router_provider.dart';
import 'app/routing/app_router_routes.dart';
// import 'l10n/localizations/app_localizations.dart';
// import 'l10n/providers/locale_provider.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class App extends ConsumerWidget {
  const App({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final locale = ref.watch(
    //   localeProvider,
    // );

    // final themeMode = ref.watch(
    //   themeModeProvider,
    // );

    final goRouter = ref.read(
      goRouterProvider,
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      // Routing
      routerConfig: goRouter,

      // Themes
      // theme: ref.read(
      //   themeDataProvider(
      //     ThemeMode.light,
      //   ),
      // ),
      // darkTheme: ref.read(
      //   themeDataProvider(
      //     ThemeMode.dark,
      //   ),
      // ),
      // themeMode: themeMode,

      // Localization
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // locale: locale,

      // onGenerateTitle: (
      //   BuildContext context,
      // ) {
      //   return AppLocalizations.of(
      //     context,
      //   ).appName;
      // },
    );
  }
}
