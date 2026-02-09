import 'package:first_app/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension RegisterRouting on BuildContext {
  void registerToLogin() {
    return goNamed(
      AppRouterEnum.login.name,
    );
  }
}
