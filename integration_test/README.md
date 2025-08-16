# Integration Tests

This directory contains integration tests for the Sentry Ghana app. These tests run on a real device or emulator and test the app's functionality end-to-end.

## Setup

Before running the tests, make sure you have:

1. A running emulator or connected physical device
2. The Supabase backend is properly set up with the required tables and data

## Required Test Data

### For Police Authentication Tests

The police authentication tests require specific test data to be present in your Supabase database:

1. In the `police_credentials` table:
   - A record with service number `12345` and a valid Ghana Card ID (e.g., `GHA-123456789-0`) for an existing officer
   - A record with service number `54321` and a valid Ghana Card ID (e.g., `GHA-123456789-0`) for a new officer registration

2. In the `users` table:
   - A user record for the existing police officer with service number `12345` and email `police@example.com`
   - No user record should exist for service number `54321` (this will be created during the test)

You can create this test data using the Supabase dashboard or by running SQL queries.

### SQL Setup Script

```sql
-- Create test data for police_credentials
INSERT INTO police_credentials (service_number, ghana_card_id)
VALUES 
  ('12345', 'GHA-123456789-0'),
  ('54321', 'GHA-123456789-0');

-- Create test user for existing police officer
-- Note: The actual user creation should happen through the Auth API
-- This is just an example of what the record should look like
INSERT INTO users (id, email, user_type, is_verified, verification_status, onboarding_submitted, service_number)
VALUES 
  ('existing-user-id', 'police@example.com', 'police_officer', true, 'verified', true, '12345');
```

## Running the Tests

To run all integration tests:

```bash
flutter test integration_test
```

To run a specific test file:

```bash
flutter test integration_test/police_auth_test.dart
```

## Notes

- The OTP verification in the police registration flow uses a hardcoded value (`123456`). In a real-world scenario, you would need to either:
  - Mock the email service and intercept the OTP
  - Use a test email account and retrieve the OTP programmatically
  - Configure your test environment to accept a known OTP for test accounts

- These tests use real authentication against your Supabase instance. Make sure to clean up any test data created during the tests.

- Some tests may fail if the UI changes or if the test data is not set up correctly. Always keep the tests updated with UI changes. 