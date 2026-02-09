import 'package:first_app/app/core/storage/app_storage.dart';
import 'package:first_app/app/core/storage/app_storage_provider.dart';
import 'package:first_app/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({
    super.key,
  });

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();

    // Code

    Future.delayed(
      const Duration(
        seconds: 2,
      ),
      () {
        final appStorage = ref.read(
          appStorageProvider,
        );

        final isLoggedIn = appStorage.read<bool>(
          key: AppStorageKeys.isLoggedIn,
          defaultValue: false,
        );

        if (!isLoggedIn) {
          context.goNamed(
            AppRouterEnum.login.name,
          );

          return;
        }

        final username = appStorage.read<String?>(
          key: AppStorageKeys.username,
          defaultValue: null,
        );

        context.goNamed(
          AppRouterEnum.nav.name,
          pathParameters: {
            AppRouterKeys.subPage: 'NewsFeed',
          },
          queryParameters: {
            AppRouterKeys.username: username,
          },
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: Container(
        color: Colors.cyan,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Text
              Text(
                'App',
              ),

              // Progress
              CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Code

    super.dispose();
  }
}
