import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';

part 'auth_dto.freezed.dart';
part 'auth_dto.g.dart';

@freezed
class LoginDto with _$LoginDto {
  const factory LoginDto({
    required String email,
    required String password,
    required UserType userType,
  }) = _LoginDto;

  factory LoginDto.fromJson(Map<String, dynamic> json) =>
      _$LoginDtoFromJson(json);
}

@freezed
class SignupDto with _$SignupDto {
  const factory SignupDto({
    required String email,
    required String password,
    required UserType userType,
    String? serviceNumber,
  }) = _SignupDto;

  factory SignupDto.fromJson(Map<String, dynamic> json) =>
      _$SignupDtoFromJson(json);
}

@freezed
class VerifyUserDto with _$VerifyUserDto {
  const factory VerifyUserDto({
    required String ghanaCardId,
    required String ghanaCardFrontUrl,
    required String ghanaCardBackUrl,
    required String selfiePhotoUrl,
  }) = _VerifyUserDto;

  factory VerifyUserDto.fromJson(Map<String, dynamic> json) =>
      _$VerifyUserDtoFromJson(json);
}

@freezed
class UpdateUserDto with _$UpdateUserDto {
  const factory UpdateUserDto({
    required String email,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String ghanaCard,
    required UserType userType,
    String? serviceNumber,
  }) = _UpdateUserDto;

  factory UpdateUserDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserDtoFromJson(json);
}

@freezed
class ResetPasswordDto with _$ResetPasswordDto {
  const factory ResetPasswordDto({
    required String email,
  }) = _ResetPasswordDto;

  factory ResetPasswordDto.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordDtoFromJson(json);
}

@freezed
class UpdatePasswordDto with _$UpdatePasswordDto {
  const factory UpdatePasswordDto({
    required String token,
    required String newPassword,
  }) = _UpdatePasswordDto;

  factory UpdatePasswordDto.fromJson(Map<String, dynamic> json) =>
      _$UpdatePasswordDtoFromJson(json);
}
