import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:sentry_ghana/core/data/dto/auth_dto.dart';
import 'package:sentry_ghana/core/data/models/failure.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';
import 'package:sentry_ghana/core/data/repositories/auth_repository_interface.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository implements IAuthRepository {
  AuthRepository(this._supabaseClient);
  final SupabaseClient _supabaseClient;

  @override
  Future<Either<Failure, UserModel>> login(LoginDto loginDto) async {
    try {
      final response = await _supabaseClient.auth.signInWithPassword(
        email: loginDto.email,
        password: loginDto.password,
      );

      if (response.user == null) {
        return left(
          const Failure.auth(
            message: 'Failed to login. Please check your credentials.',
          ),
        );
      }

      // Get user data from database
      final userData = await _supabaseClient
          .from('users')
          .select()
          .eq('id', response.user!.id)
          .single();

      return right(UserModel.fromMap(userData));
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> signup(SignupDto signupDto) async {
    try {
      // Only citizens can sign up
      if (signupDto.userType != UserType.citizen) {
        return left(
          const Failure.auth(
            message: 'Only citizens can sign up through this method.',
          ),
        );
      }

      final response = await _supabaseClient.auth.signUp(
        email: signupDto.email,
        password: signupDto.password,
      );

      if (response.user == null) {
        return left(
          const Failure.auth(
            message: 'Failed to create account. Please try again.',
          ),
        );
      }

      // Create unverified user record in database
      final userData = await _supabaseClient
          .from('users')
          .insert({
            'id': response.user!.id,
            'email': signupDto.email,
            'user_type': signupDto.userType.name,
            'is_verified': false,
          })
          .select()
          .single();

      return right(UserModel.fromMap(userData));
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> initiatePoliceAuth(
    String serviceNumber,
    String email,
    String ghanaCardId,
  ) async {
    try {
      // Verify police credentials first
      final policeResponse = await _supabaseClient
          .from('police_credentials')
          .select('ghana_card_id')
          .eq('service_number', serviceNumber)
          .maybeSingle();

      if (policeResponse == null) {
        return left(
          const Failure.auth(
            message: 'Invalid police service number.',
          ),
        );
      }

      // Verify Ghana Card ID matches
      if (policeResponse['ghana_card_id'] != ghanaCardId) {
        return left(
          const Failure.auth(
            message: 'Service number does not match Ghana Card.',
          ),
        );
      }

      // Check if police officer already has an account
      final existingUser = await _supabaseClient
          .from('users')
          .select()
          .eq('service_number', serviceNumber)
          .maybeSingle();

      if (existingUser != null) {
        return left(
          const Failure.auth(
            message: 'An account already exists for this service number.',
          ),
        );
      }

      // Send OTP for password setup
      await _supabaseClient.auth.signInWithOtp(
        email: email,
      );

      return right(null);
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> completePoliceAuth(
    String token,
    String password,
    UserModel user,
  ) async {
    try {
      final response = await _supabaseClient.auth.verifyOTP(
        email: user.email,
        token: token,
        type: OtpType.magiclink,
      );

      if (response.user == null) {
        return left(
          const Failure.auth(
            message: 'Invalid or expired verification code.',
          ),
        );
      }

      // Set password for the police officer
      await _supabaseClient.auth.updateUser(
        UserAttributes(password: password),
      );

      // Create user record in database
      final userData = await _supabaseClient
          .from('users')
          .insert({
            'id': response.user!.id,
            'email': user.email,
            'user_type': user.userType.name,
            'is_verified': user.isVerified,
            'verification_status': user.verificationStatus.name,
            'onboarding_submitted': user.onboardingSubmitted,
            'onboarding_step': user.onboardingStep.name,
            'service_number': user.serviceNumber,
            'ghana_card_id': user.ghanaCardId,
          })
          .select()
          .single();

      return right(UserModel.fromMap(userData));
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> verifyCitizen(
    VerifyUserDto verifyDto,
  ) async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) {
        return left(
          const Failure.auth(
            message: 'No user found. Please sign in again.',
          ),
        );
      }

      // Call the Edge Function for verification
      final response = await _supabaseClient.functions.invoke(
        'verify-citizen',
        body: {
          'userId': user.id,
          'ghanaCardId': verifyDto.ghanaCardId,
          'ghanaCardFrontUrl': verifyDto.ghanaCardFrontUrl,
          'ghanaCardBackUrl': verifyDto.ghanaCardBackUrl,
          'selfiePhotoUrl': verifyDto.selfiePhotoUrl,
        },
      );

      if (response.status != 200) {
        final error = response.data['error'] as String?;
        return left(Failure.auth(message: error ?? 'Verification failed'));
      }

      final userData = response.data['user'] as Map<String, dynamic>;
      return right(UserModel.fromMap(userData));
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyServiceNumber(
    String serviceNumber,
  ) async {
    try {
      // Verify police credentials
      final policeResponse = await _supabaseClient
          .from('police_credentials')
          .select('ghana_card_id')
          .eq('service_number', serviceNumber)
          .maybeSingle();

      if (policeResponse == null) {
        return left(
          const Failure.auth(
            message: 'Invalid police service number.',
          ),
        );
      }

      // Check if police officer already has an account
      final existingUser = await _supabaseClient
          .from('users')
          .select()
          .eq('service_number', serviceNumber)
          .maybeSingle();

      if (existingUser != null) {
        return right(false);
      }

      return right(true);
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> verifyPolice(
    String serviceNumber,
    String ghanaCard,
  ) async {
    try {
      // First verify service number
      final serviceNumberResult = await verifyServiceNumber(serviceNumber);

      return serviceNumberResult.fold(
        left,
        (_) async {
          // Get Ghana Card for the service number
          final policeResponse = await _supabaseClient
              .from('police_credentials')
              .select('ghana_card_id')
              .eq('service_number', serviceNumber)
              .single();

          if (policeResponse['ghana_card_id'] != ghanaCard) {
            return left(
              const Failure.auth(
                message: 'Service number does not match Ghana Card.',
              ),
            );
          }

          // Return pending police model
          return right(
            UserModel.pendingPolice(
              serviceNumber: serviceNumber,
              ghanaCardId: ghanaCard,
            ),
          );
        },
      );
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUserProfile(
    UpdateUserDto updateDto,
  ) async {
    try {
      // Check if Ghana Card is already registered
      final response = await _supabaseClient
          .from('users')
          .select('ghana_card_id')
          .eq('ghana_card_id', updateDto.ghanaCard)
          .maybeSingle();

      if (response != null) {
        return left(
          const Failure.auth(
            message: 'This Ghana Card number is already registered.',
          ),
        );
      }

      // If user type is police, verify credentials
      if (updateDto.userType == UserType.police_officer) {
        final policeResponse = await _supabaseClient
            .from('police_credentials')
            .select('ghana_card_id')
            .eq('service_number', updateDto.serviceNumber ?? '')
            .maybeSingle();

        if (policeResponse == null ||
            policeResponse['ghana_card_id'] != updateDto.ghanaCard) {
          return left(
            const Failure.auth(
              message: 'Invalid police credentials.',
            ),
          );
        }
      }

      // Update the user profile
      final userId = _supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        return left(const Failure.validation(message: 'User ID is missing'));
      }

      try {
        // Update the user profile
        final updateResponse = await _supabaseClient
            .from('users')
            .update({
              'email': updateDto.email,
              'first_name': updateDto.firstName,
              'last_name': updateDto.lastName,
              'phone_number': updateDto.phoneNumber,
              'ghana_card_id': updateDto.ghanaCard,
              'user_type': updateDto.userType.name,
              'service_number': updateDto.serviceNumber,
            })
            .eq('id', userId)
            .select()
            .single();

        return right(UserModel.fromMap(updateResponse));
      } catch (e) {
        return left(Failure.unexpected(message: e.toString()));
      }
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _supabaseClient.auth.signOut();
      return right(null);
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isAuthenticated() async {
    try {
      final user = _supabaseClient.auth.currentUser;
      return right(user != null);
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel?>> getCurrentUser() async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) {
        return right(null);
      }

      // Get user data from database
      final userData = await _supabaseClient
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      return right(UserModel.fromMap(userData));
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(
    ResetPasswordDto resetPasswordDto,
  ) async {
    try {
      await _supabaseClient.auth.resetPasswordForEmail(
        resetPasswordDto.email,
      );
      return right(null);
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updatePassword(
    UpdatePasswordDto updatePasswordDto,
  ) async {
    try {
      await _supabaseClient.auth.verifyOTP(
        token: updatePasswordDto.token,
        type: OtpType.recovery,
        email: _supabaseClient.auth.currentUser?.email,
      );

      await _supabaseClient.auth.updateUser(
        UserAttributes(password: updatePasswordDto.newPassword),
      );

      return right(null);
    } on AuthException catch (e) {
      return left(Failure.auth(message: e.message));
    } on SocketException {
      return left(
        const Failure.network(
          message: 'No internet connection. Please try again.',
        ),
      );
    } catch (e) {
      return left(Failure.unexpected(message: e.toString()));
    }
  }
}
