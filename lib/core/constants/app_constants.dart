class AppConstants {
  // Supabase Configuration
  // Replace these with your actual Supabase credentials
  static const String supabaseUrl = 'https://tfpfgrjornxrfqraiubd.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRmcGZncmpvcm54cmZxcmFpdWJkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDQ1NjMwNTIsImV4cCI6MjA2MDEzOTA1Mn0.qcgvicnlideJJKXFX76EpHmIwmh1rYKr5Fo44JrXDjM';

  // Hive box names
  static const String authBox = 'authBox';
  static const String userBox = 'userBox';

  // Routes
  static const String loginRoute = '/login';
  static const String signupRoute = '/signup';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';
  static const String forgotPasswordRoute = '/forgot-password';

  // Onboarding Routes
  static const String onboardingRoute = '/onboarding';
  static const String personalInfoRoute = '/onboarding/personal-info';
  static const String ghanaCardVerificationRoute = '/onboarding/ghana-card';
  static const String verificationStatusRoute = '/onboarding/status';
}
