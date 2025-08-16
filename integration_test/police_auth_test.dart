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

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Police Authentication Flow Tests', () {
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

    // Helper function to navigate to login page and select police tab
    Future<void> navigateToPoliceLogin(WidgetTester tester) async {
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

      // Switch to the police tab
      await tester.tap(find.text('Police'));
      await tester.pumpAndSettle();
    }

    testWidgets('Existing police officer login flow', (tester) async {
      await navigateToPoliceLogin(tester);

      // Enter service number for an existing police officer
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Service Number'),
        '12345', // Use a service number that already exists in the database
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for the service number verification
      await tester.pump(const Duration(seconds: 2));

      // Verify we're on the email/password step
      expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Password'), findsOneWidget);

      // Enter credentials
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'police@example.com', // Use an email that exists
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'password123',
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login as Police'));
      await tester.pumpAndSettle();

      // Wait for login to complete
      await tester.pump(const Duration(seconds: 2));

      // Verify we're on the home page
      expect(find.text('Sentry Ghana'), findsOneWidget);

      // Logout
      await tester.tap(find.byIcon(Icons.person));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      // Verify we're back on the login page
      expect(find.text('Welcome Back'), findsOneWidget);
    });

    testWidgets('New police officer registration flow', (tester) async {
      await navigateToPoliceLogin(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Service Number'),
        '67890',
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for the service number verification
      await tester.pump(const Duration(seconds: 2));

      // Verify we're on the new email/password/ghana card step
      expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
      expect(
        find.widgetWithText(TextFormField, 'Ghana Card ID'),
        findsOneWidget,
      );

      // Enter details
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'new.police@example.com', // Use a new email
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Ghana Card ID'),
        'GHA-123456789-0', // Use the Ghana Card ID that matches the service number in the database
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for OTP to be sent
      await tester.pump(const Duration(seconds: 2));

      // Verify we're on the OTP verification step
      expect(find.text('Enter the verification code'), findsOneWidget);

      // Enter OTP and password
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Verification Code'),
        '123456', // This is a test OTP - in a real test you would need to get this from the email
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'New Password'),
        'newpassword123',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Confirm Password'),
        'newpassword123',
      );
      await tester
          .tap(find.widgetWithText(ElevatedButton, 'Complete Registration'));
      await tester.pumpAndSettle();

      // Wait for registration to complete
      await tester.pump(const Duration(seconds: 2));

      // Verify we're on the home page
      expect(find.text('Sentry Ghana'), findsOneWidget);

      // Logout
      await tester.tap(find.byIcon(Icons.person));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      // Verify we're back on the login page
      expect(find.text('Welcome Back'), findsOneWidget);
    });

    testWidgets('Invalid service number for police login', (tester) async {
      await navigateToPoliceLogin(tester);

      // Enter an invalid service number
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Service Number'),
        '99999', // Service number that doesn't exist
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for error
      await tester.pump(const Duration(seconds: 2));

      // Expect error message
      expect(
        find.text('Invalid police service number.'),
        findsOneWidget,
      );
    });

    testWidgets('Incorrect Ghana Card ID for new police registration',
        (tester) async {
      await navigateToPoliceLogin(tester);

      // Enter service number for a new police officer
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Service Number'),
        '54321', // Use a service number that exists in police_credentials but not in users
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for the service number verification
      await tester.pump(const Duration(seconds: 2));

      // Enter incorrect Ghana Card ID
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'new.police@example.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Ghana Card ID'),
        'WRONG-ID-12345', // Incorrect Ghana Card ID
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for error
      await tester.pump(const Duration(seconds: 2));

      // Expect error message
      expect(
        find.text('Service number does not match Ghana Card.'),
        findsOneWidget,
      );
    });

    testWidgets('Incorrect credentials for existing police login',
        (tester) async {
      await navigateToPoliceLogin(tester);

      // Enter service number for an existing police officer
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Service Number'),
        '12345', // Use a service number that already exists in the database
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Continue'));
      await tester.pumpAndSettle();

      // Wait for the service number verification
      await tester.pump(const Duration(seconds: 2));

      // Enter incorrect credentials
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'police@example.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'wrongpassword',
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login as Police'));
      await tester.pumpAndSettle();

      // Wait for error
      await tester.pump(const Duration(seconds: 2));

      // Expect error message
      expect(
        find.text('Invalid login credentials'),
        findsOneWidget,
      );
    });
  });
}
