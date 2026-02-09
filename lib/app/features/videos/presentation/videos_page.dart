import 'package:first_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class VideosPage extends ConsumerWidget {
  const VideosPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: AppTextWidget(
          text: 'Videos',
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ar
            TextButton(
              onPressed: () async {
                // ref
                //     .read(
                //       appLocalizationProvider,
                //     )
                //     .changeLocale(
                //       localeKey: AppLocalization.arabicLocale,
                //     );
              },
              child: const Text(
                'Ar',
              ),
            ),

            // En
            TextButton(
              onPressed: () async {
                // ref
                //     .read(
                //       appLocalizationProvider,
                //     )
                //     .changeLocale(
                //       localeKey: AppLocalization.englishLocale,
                //     );
              },
              child: const Text(
                'En',
              ),
            ),

            // Theme 01 Light
            TextButton(
              onPressed: () async {
                // ref
                //     .read(
                //       appThemesProvider,
                //     )
                //     .changeTheme(
                //       themeName: AppThemesKeys.theme01,
                //       themeMode: ThemeMode.light,
                //     );
              },
              child: const Text(
                'Theme 01 Light',
              ),
            ),

            // Theme 01 Dark
            TextButton(
              onPressed: () async {
                // ref
                //     .read(
                //       appThemesProvider,
                //     )
                //     .changeTheme(
                //       themeName: AppThemesKeys.theme01,
                //       themeMode: ThemeMode.dark,
                //     );
              },
              child: const Text(
                'Theme 01 Dark',
              ),
            ),

            // Theme 02 Light
            TextButton(
              onPressed: () async {
                // ref
                //     .read(
                //       appThemesProvider,
                //     )
                //     .changeTheme(
                //       themeName: AppThemesKeys.theme02,
                //       themeMode: ThemeMode.light,
                //     );
              },
              child: const Text(
                'Theme 02 Light',
              ),
            ),

            // Theme 02 Dark
            TextButton(
              onPressed: () async {
                // ref
                //     .read(
                //       appThemesProvider,
                //     )
                //     .changeTheme(
                //       themeName: AppThemesKeys.theme02,
                //       themeMode: ThemeMode.dark,
                //     );
              },
              child: const Text(
                'Theme 02 Dark',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
