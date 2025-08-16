import 'package:dartz/dartz.dart';
import 'package:sentry_ghana/core/data/dto/auth_dto.dart';
import 'package:sentry_ghana/core/data/models/failure.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';

abstract class IAuthRepository {
  /// Login with email and password
  Future<Either<Failure, UserModel>> login(LoginDto loginDto);

  /// Sign up as a citizen
  Future<Either<Failure, UserModel>> signup(SignupDto signupDto);

  /// Initiate police officer authentication with service number
  Future<Either<Failure, void>> initiatePoliceAuth(
    String serviceNumber,
    String email,
    String ghanaCardId,
  );

  /// Complete police officer authentication with OTP and password
  Future<Either<Failure, UserModel>> completePoliceAuth(
    String token,
    String password,
    UserModel user,
  );

  /// Verify citizen with Ghana Card and photo
  Future<Either<Failure, UserModel>> verifyCitizen(VerifyUserDto verifyDto);

  /// Verify police officer credentials
  Future<Either<Failure, UserModel>> verifyPolice(
    String serviceNumber,
    String ghanaCard,
  );

  /// Update user profile with additional information
  Future<Either<Failure, UserModel>> updateUserProfile(UpdateUserDto updateDto);

  /// Logout current user
  Future<Either<Failure, void>> logout();

  /// Check if user is authenticated
  Future<Either<Failure, bool>> isAuthenticated();

  /// Get current user data
  Future<Either<Failure, UserModel?>> getCurrentUser();

  /// Reset password for email
  Future<Either<Failure, void>> resetPassword(
    ResetPasswordDto resetPasswordDto,
  );

  /// Update password with token
  Future<Either<Failure, void>> updatePassword(
    UpdatePasswordDto updatePasswordDto,
  );

  /// Verify service number
  Future<Either<Failure, bool>> verifyServiceNumber(String serviceNumber);
}
