import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sentry_ghana/core/application/routing/app_router.dart';
import 'package:sentry_ghana/core/constants/app_constants.dart';
import 'package:sentry_ghana/core/data/datasources/local_storage_service.dart';
import 'package:sentry_ghana/core/theme/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Note: Police authentication flow tests are in police_auth_test.dart

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-end tests', () {
    late ProviderContainer container;
    late GoRouter router;

    setUpAll(() async {
      // Initialize Hive first
      await LocalStorageService.init();

      // Then initialize Supabase
      await Supabase.initialize(
        url: AppConstants.supabaseUrl,
        anonKey: AppConstants.supabaseAnonKey,
      );
    });

    setUp(() {
      container = ProviderContainer();
      router = container.read(routerProvider);
    });

    tearDown(() {
      container.dispose();
    });

    group('Login Flow', () {
      testWidgets('Invalid login attempt', (tester) async {
        // Build our app and trigger a frame
        await tester.pumpWidget(
          ProviderScope(
            parent: container,
            child: MaterialApp.router(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              routerConfig: router,
            ),
          ),
        );

        // Wait for the initial route to load
        await tester.pumpAndSettle();

        // Verify we're on the login page
        expect(find.text('Welcome Back'), findsOneWidget);

        // Test invalid login
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Email'),
          'samwillsquaye@gmail.com',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Password'),
          'wrongpassword',
        );
        await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
        await tester.pumpAndSettle();

        // Wait for SnackBar to appear
        await tester.pump(const Duration(seconds: 1));
        expect(
          find.text('Failed to login. Please check your credentials.'),
          findsOneWidget,
        );
      });

      testWidgets('Valid login and logout', (tester) async {
        // Build our app and trigger a frame
        await tester.pumpWidget(
          ProviderScope(
            parent: container,
            child: MaterialApp.router(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              routerConfig: router,
            ),
          ),
        );

        // Wait for the initial route to load
        await tester.pumpAndSettle();

        // Login with valid credentials
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Email'),
          'samwillsquaye@gmail.com',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Password'),
          'password123',
        );
        await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
        await tester.pumpAndSettle();

        // Wait for SnackBar to appear
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('Login successful!'), findsOneWidget);

        // Verify we're on the home page
        expect(find.byType(AppBar), findsOneWidget);
        expect(find.text('Sentry Ghana'), findsOneWidget);

        // Logout
        await tester.tap(find.byIcon(Icons.person));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Logout'));
        await tester.pumpAndSettle();

        // Verify we're back on the login page
        expect(find.text('Welcome Back'), findsOneWidget);
      });
    });

    group('Signup Flow', () {
      testWidgets('Invalid signup attempt', (tester) async {
        // Build our app and trigger a frame
        await tester.pumpWidget(
          ProviderScope(
            parent: container,
            child: MaterialApp.router(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              routerConfig: router,
            ),
          ),
        );

        // Wait for the initial route to load
        await tester.pumpAndSettle();

        // Go to signup page
        await tester.tap(find.text('Sign Up'));
        await tester.pumpAndSettle();

        // Verify we're on the signup page
        expect(find.text('Join Sentry Ghana'), findsOneWidget);

        // Test invalid signup
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Full Name'),
          'Test User',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Email'),
          'invalid-email',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Phone Number'),
          '123',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Password'),
          'short',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Confirm Password'),
          'different',
        );
        await tester.tap(find.widgetWithText(ElevatedButton, 'Sign Up'));
        await tester.pumpAndSettle();
        expect(find.text('Please enter a valid email'), findsOneWidget);
        expect(
          find.text('Password must be at least 6 characters'),
          findsOneWidget,
        );
        expect(find.text('Passwords do not match'), findsOneWidget);
      });

      testWidgets('Valid signup and profile verification', (tester) async {
        // Build our app and trigger a frame
        await tester.pumpWidget(
          ProviderScope(
            parent: container,
            child: MaterialApp.router(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              routerConfig: router,
            ),
          ),
        );
      });
    });

    group('Forgot Password Flow', () {
      testWidgets('Invalid email for password reset', (tester) async {
        // Build our app and trigger a frame
        await tester.pumpWidget(
          ProviderScope(
            parent: container,
            child: MaterialApp.router(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              routerConfig: router,
            ),
          ),
        );

        // Wait for the initial route to load
        await tester.pumpAndSettle();

        await tester.tap(find.text('Forgot Password?'));
        await tester.pumpAndSettle();

        // Test invalid email
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Email'),
          'invalid-email',
        );
        await tester.tap(find.widgetWithText(ElevatedButton, 'Reset Password'));
        await tester.pumpAndSettle();
        expect(find.text('Please enter a valid email'), findsOneWidget);
      });

      testWidgets('Valid email for password reset', (tester) async {
        // Build our app and trigger a frame
        await tester.pumpWidget(
          ProviderScope(
            parent: container,
            child: MaterialApp.router(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              routerConfig: router,
            ),
          ),
        );

        // Wait for the initial route to load
        await tester.pumpAndSettle();

        await tester.tap(find.text('Forgot Password?'));
        await tester.pumpAndSettle();

        // Test with valid email
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Email'),
          'quaynorcodes@gmail.com',
        );
        await tester.tap(find.widgetWithText(ElevatedButton, 'Reset Password'));
        await tester.pumpAndSettle();

        // Wait for SnackBar to appear
        await tester.pump(const Duration(seconds: 1));
        expect(
          find.text(
            'Reset email sent successfully! Check your email for instructions.',
          ),
          findsOneWidget,
        );
      });
    });
  });
}
