part of 'app_router_routes.dart';

enum AppRouterEnum {
  // Splash
  splash(
    name: 'splash',
    path: '/',
  ),

  // Auth
  register(
    name: 'register',
    path: '/register',
  ),
  login(
    name: 'login',
    path: '/login',
  ),

  // Nav: /nav/notifications?username=asdsad
  nav(
    name: 'nav',
    path: '/nav/:${AppRouterKeys.subPage}',
  ),

  // Products
  products(
    name: 'products',
    path: '/products',
  ),
  productDetails(
    name: 'productDetails',
    path: '/:${AppRouterKeys.id}',
  ),
  productBills(
    name: 'productBills',
    path: '/bills',
  ),

  // Movies
  movies(
    name: 'movies',
    path: '/movies',
  ),
  movieDetails(
    name: 'movieDetails',
    path: '/movies/:${AppRouterKeys.id}',
  ),
  moviePay(
    name: 'moviePay',
    path: '/movies/:${AppRouterKeys.id}/pay',
  ),
  ;

  final String name;
  final String path;

  const AppRouterEnum({
    required this.name,
    required this.path,
  });
}
