import 'package:go_router/go_router.dart';
import 'package:myapp/features/auth/presentation/screens/login_screen.dart';
import 'package:myapp/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:myapp/features/brands/presentation/screens/brand_screen.dart';
import 'package:myapp/features/categories/presentation/screens/category_screen.dart';
import 'package:myapp/features/services/presentation/screens/service_screen.dart';
import 'package:myapp/features/components/presentation/screens/component_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const MyHomePage(),
    ),
    GoRoute(
      path: '/brands',
      builder: (context, state) => const BrandScreen(),
    ),
    GoRoute(
      path: '/categories',
      builder: (context, state) => const CategoryScreen(),
    ),
    GoRoute(
      path: '/services',
      builder: (context, state) => const ServiceScreen(),
    ),
    GoRoute(
      path: '/components',
      builder: (context, state) => const ComponentScreen(),
    ),
  ],
);
