import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/login/presentation/login_page.dart';
import '../features/nav/presentation/nav_page.dart';
import '../features/register/presentation/register_page.dart';
import '../features/splash/presentation/splash_page.dart';
import '../global_pages/error/app_error_page.dart';

part 'app_router_enum.dart';
part 'app_router_keys.dart';

abstract class AppRouterRoutes {
  static final routes = [
    // Root
    GoRoute(
      name: AppRouterEnum.splash.name,
      path: AppRouterEnum.splash.path,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const SplashPage();
      },
    ),

    //region Auth

    // Register
    GoRoute(
      name: AppRouterEnum.register.name,
      path: AppRouterEnum.register.path,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const RegisterPage();
      },
    ),

    // Login
    GoRoute(
      name: AppRouterEnum.login.name,
      path: AppRouterEnum.login.path,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const LoginPage();
      },
    ),

    //endregion Auth

    // Nav
    GoRoute(
      name: AppRouterEnum.nav.name,
      path: AppRouterEnum.nav.path,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        final pathParameters = state.pathParameters;
        final queryParameters = state.uri.queryParameters;

        final subPage = pathParameters[AppRouterKeys.subPage] as String?;
        final username = queryParameters[AppRouterKeys.username] as String?;

        if (subPage == null) {
          return const AppErrorPage(
            message: 'Nav page must be with subPage',
          );
        }

        return NavPage(
          subPage: subPage,
          username: username,
        );
      },
    ),

    ///region Products

    // // Products
    // GoRoute(
    //   name: AppRouterEnum.products.name,
    //   path: AppRouterEnum.products.path,
    //   builder: (
    //     BuildContext context,
    //     GoRouterState state,
    //   ) {
    //     return const ProductsPage();
    //   },
    //   routes: [
    //     // Product Details
    //     GoRoute(
    //       name: AppRouterEnum.productDetails.name,
    //       path: AppRouterEnum.productDetails.path,
    //       builder: (
    //         BuildContext context,
    //         GoRouterState state,
    //       ) {
    //         return const ProductDetailsPage();
    //       },
    //       routes: [
    //         // Product Bills
    //         GoRoute(
    //           name: AppRouterEnum.productBills.name,
    //           path: AppRouterEnum.productBills.path,
    //           builder: (
    //             BuildContext context,
    //             GoRouterState state,
    //           ) {
    //             return const ProductBillsPage();
    //           },
    //         ),
    //       ],
    //     ),
    //   ],
    // ),

    ///endregion Products

    ///region Movies

    // Movies
    // GoRoute(
    //   name: AppRouterEnum.movies.name,
    //   path: AppRouterEnum.movies.path,
    //   // builder: (
    //   //     BuildContext context,
    //   //     GoRouterState state,
    //   //     ) {
    //   //   return const MoviesPage();
    //   // },
    // ),
    //
    // // Movie Details
    // GoRoute(
    //   name: AppRouterEnum.movieDetails.name,
    //   path: AppRouterEnum.movieDetails.path,
    //   // builder: (
    //   //     BuildContext context,
    //   //     GoRouterState state,
    //   //     ) {
    //   //   return const MovieDetailsPage();
    //   // },
    // ),
    //
    // // Movie Pay
    // GoRoute(
    //   path: AppRouterEnum.moviePay.path,
    //   name: AppRouterEnum.moviePay.name,
    //   // builder: (
    //   //     BuildContext context,
    //   //     GoRouterState state,
    //   //     ) {
    //   //   return const MoviePayPage();
    //   // },
    // ),

    ///endregion Movies
  ];
}
