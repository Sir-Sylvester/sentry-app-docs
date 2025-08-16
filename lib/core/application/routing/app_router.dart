import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/constants/app_constants.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';
import 'package:sentry_ghana/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:sentry_ghana/features/auth/presentation/pages/login_page.dart';
import 'package:sentry_ghana/features/auth/presentation/pages/signup_page.dart';
import 'package:sentry_ghana/features/home/presentation/pages/home_page.dart';
import 'package:sentry_ghana/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:sentry_ghana/features/profile/presentation/pages/profile_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final currentUser = authState.user;

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppConstants.homeRoute,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isInAuthRoute = state.matchedLocation == AppConstants.loginRoute ||
          state.matchedLocation == AppConstants.signupRoute ||
          state.matchedLocation == AppConstants.forgotPasswordRoute;

      final isInOnboarding =
          state.matchedLocation == AppConstants.onboardingRoute ||
              state.matchedLocation.startsWith(AppConstants.onboardingRoute);

      if ((authState.status == AuthStatus.unauthenticated ||
              authState.status == AuthStatus.initial) &&
          !isInAuthRoute) {
        return AppConstants.loginRoute;
      }

      if (authState.status == AuthStatus.initial) {
        return null;
      }

      final needsOnboarding = currentUser != null &&
          (currentUser.userType == UserType.citizen &&
              !currentUser.onboardingSubmitted);

      if (needsOnboarding && !isInOnboarding) {
        return AppConstants.onboardingRoute;
      }

      final verifiedPolice = currentUser != null &&
          (currentUser.userType == UserType.police_officer &&
              currentUser.isVerified == true);

      if (verifiedPolice && !isInOnboarding) {
        return AppConstants.homeRoute;
      }

      return null;
    },
    routes: [
      // Auth routes
      GoRoute(
        path: AppConstants.loginRoute,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppConstants.signupRoute,
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: AppConstants.forgotPasswordRoute,
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // Onboarding routes
      GoRoute(
        path: AppConstants.onboardingRoute,
        builder: (context, state) => const OnboardingPage(),
      ),

      // App routes
      GoRoute(
        path: AppConstants.homeRoute,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppConstants.profileRoute,
        builder: (context, state) => const ProfilePage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.matchedLocation}'),
      ),
    ),
  );
});
