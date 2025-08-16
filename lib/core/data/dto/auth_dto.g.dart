// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginDtoImpl _$$LoginDtoImplFromJson(Map<String, dynamic> json) =>
    _$LoginDtoImpl(
      email: json['email'] as String,
      password: json['password'] as String,
      userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
    );

Map<String, dynamic> _$$LoginDtoImplToJson(_$LoginDtoImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'userType': _$UserTypeEnumMap[instance.userType]!,
    };

const _$UserTypeEnumMap = {
  UserType.citizen: 'citizen',
  UserType.police_officer: 'police_officer',
};

_$SignupDtoImpl _$$SignupDtoImplFromJson(Map<String, dynamic> json) =>
    _$SignupDtoImpl(
      email: json['email'] as String,
      password: json['password'] as String,
      userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
      serviceNumber: json['serviceNumber'] as String?,
    );

Map<String, dynamic> _$$SignupDtoImplToJson(_$SignupDtoImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'serviceNumber': instance.serviceNumber,
    };

_$VerifyUserDtoImpl _$$VerifyUserDtoImplFromJson(Map<String, dynamic> json) =>
    _$VerifyUserDtoImpl(
      ghanaCardId: json['ghanaCardId'] as String,
      ghanaCardFrontUrl: json['ghanaCardFrontUrl'] as String,
      ghanaCardBackUrl: json['ghanaCardBackUrl'] as String,
      selfiePhotoUrl: json['selfiePhotoUrl'] as String,
    );

Map<String, dynamic> _$$VerifyUserDtoImplToJson(_$VerifyUserDtoImpl instance) =>
    <String, dynamic>{
      'ghanaCardId': instance.ghanaCardId,
      'ghanaCardFrontUrl': instance.ghanaCardFrontUrl,
      'ghanaCardBackUrl': instance.ghanaCardBackUrl,
      'selfiePhotoUrl': instance.selfiePhotoUrl,
    };

_$UpdateUserDtoImpl _$$UpdateUserDtoImplFromJson(Map<String, dynamic> json) =>
    _$UpdateUserDtoImpl(
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      ghanaCard: json['ghanaCard'] as String,
      userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
      serviceNumber: json['serviceNumber'] as String?,
    );

Map<String, dynamic> _$$UpdateUserDtoImplToJson(_$UpdateUserDtoImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'ghanaCard': instance.ghanaCard,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'serviceNumber': instance.serviceNumber,
    };

_$ResetPasswordDtoImpl _$$ResetPasswordDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ResetPasswordDtoImpl(
      email: json['email'] as String,
    );

Map<String, dynamic> _$$ResetPasswordDtoImplToJson(
        _$ResetPasswordDtoImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
    };

_$UpdatePasswordDtoImpl _$$UpdatePasswordDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdatePasswordDtoImpl(
      token: json['token'] as String,
      newPassword: json['newPassword'] as String,
    );

Map<String, dynamic> _$$UpdatePasswordDtoImplToJson(
        _$UpdatePasswordDtoImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'newPassword': instance.newPassword,
    };
