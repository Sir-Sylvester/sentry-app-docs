// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
      isVerified: json['isVerified'] as bool,
      verificationStatus:
          $enumDecode(_$VerificationStatusEnumMap, json['verificationStatus']),
      onboardingSubmitted: json['onboardingSubmitted'] as bool,
      onboardingStep: $enumDecodeNullable(
              _$OnboardingStepEnumMap, json['onboardingStep']) ??
          OnboardingStep.personalInfo,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      ghanaCardId: json['ghanaCardId'] as String?,
      ghanaCardFrontUrl: json['ghanaCardFrontUrl'] as String?,
      ghanaCardBackUrl: json['ghanaCardBackUrl'] as String?,
      selfiePhotoUrl: json['selfiePhotoUrl'] as String?,
      serviceNumber: json['serviceNumber'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'isVerified': instance.isVerified,
      'verificationStatus':
          _$VerificationStatusEnumMap[instance.verificationStatus]!,
      'onboardingSubmitted': instance.onboardingSubmitted,
      'onboardingStep': _$OnboardingStepEnumMap[instance.onboardingStep]!,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'ghanaCardId': instance.ghanaCardId,
      'ghanaCardFrontUrl': instance.ghanaCardFrontUrl,
      'ghanaCardBackUrl': instance.ghanaCardBackUrl,
      'selfiePhotoUrl': instance.selfiePhotoUrl,
      'serviceNumber': instance.serviceNumber,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$UserTypeEnumMap = {
  UserType.citizen: 'citizen',
  UserType.police_officer: 'police_officer',
};

const _$VerificationStatusEnumMap = {
  VerificationStatus.pending: 'pending',
  VerificationStatus.verified: 'verified',
  VerificationStatus.rejected: 'rejected',
};

const _$OnboardingStepEnumMap = {
  OnboardingStep.personalInfo: 'personalInfo',
  OnboardingStep.ghanaCardVerification: 'ghanaCardVerification',
  OnboardingStep.selfieCapture: 'selfieCapture',
  OnboardingStep.verificationStatus: 'verificationStatus',
  OnboardingStep.completed: 'completed',
};
