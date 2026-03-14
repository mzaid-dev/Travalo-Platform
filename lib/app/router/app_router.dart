import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:travalo/app/router/app_routes.dart';
import 'package:travalo/features/splash/presentation/screens/splash_screen.dart';
import 'package:travalo/features/onboarding/presentation/screens/onboarding_screen.dart';

class AppRouter {

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash.path,
    routes: [
      GoRoute(
        path: AppRoutes.splash.path,
        name: AppRoutes.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding.path,
        name: AppRoutes.onboarding.name,
        builder: (context, state) => const OnboardingScreen(),
      ),
    ],
  );
}


