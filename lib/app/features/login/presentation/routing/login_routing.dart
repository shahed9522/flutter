import 'package:first_app/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension LoginRouting on BuildContext {
  Future<void> loginToNav({
    required String subPage,
    required String? email,
  }) async {
    goNamed(
      AppRouterEnum.nav.name,
      pathParameters: {
        AppRouterKeys.subPage: subPage,
      },
      queryParameters: {
        AppRouterKeys.email: email,
      },
    );
  }

  Future<void> loginToRegister() {
    return pushNamed(
      AppRouterEnum.register.name,
    );
  }
}
