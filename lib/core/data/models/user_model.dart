// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

enum UserType {
  citizen,
  police_officer,
}

enum VerificationStatus {
  pending,
  verified,
  rejected,
}

enum OnboardingStep {
  personalInfo,
  ghanaCardVerification,
  selfieCapture,
  verificationStatus,
  completed,
}

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required UserType userType,
    required bool isVerified,
    required VerificationStatus verificationStatus,
    required bool onboardingSubmitted,
    @Default(OnboardingStep.personalInfo) OnboardingStep onboardingStep,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? ghanaCardId,
    String? ghanaCardFrontUrl,
    String? ghanaCardBackUrl,
    String? selfiePhotoUrl,
    String? serviceNumber,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      id: data['id'] as String,
      email: data['email'] as String,
      userType: UserType.values.firstWhere(
        (type) => type.name == data['user_type'],
        orElse: () => UserType.citizen,
      ),
      isVerified: data['is_verified'] as bool? ?? false,
      onboardingSubmitted: data['onboarding_submitted'] as bool? ?? false,
      onboardingStep: OnboardingStep.values.firstWhere(
        (step) => step.name == (data['onboarding_step'] ?? 'personalInfo'),
        orElse: () => OnboardingStep.personalInfo,
      ),
      verificationStatus: VerificationStatus.values.firstWhere(
        (status) => status.name == (data['verification_status'] ?? 'pending'),
        orElse: () => VerificationStatus.pending,
      ),
      firstName: data['first_name'] as String?,
      lastName: data['last_name'] as String?,
      phoneNumber: data['phone_number'] as String?,
      ghanaCardId: data['ghana_card_id'] as String?,
      ghanaCardFrontUrl: data['ghana_card_front_url'] as String?,
      ghanaCardBackUrl: data['ghana_card_back_url'] as String?,
      selfiePhotoUrl: data['selfie_photo_url'] as String?,
      serviceNumber: data['service_number'] as String?,
      createdAt: data['created_at'] != null
          ? DateTime.parse(data['created_at'] as String)
          : null,
      updatedAt: data['updated_at'] != null
          ? DateTime.parse(data['updated_at'] as String)
          : null,
    );
  }

  factory UserModel.empty() {
    return const UserModel(
      id: 'pending',
      email: '',
      userType: UserType.citizen,
      isVerified: false,
      onboardingSubmitted: false,
      verificationStatus: VerificationStatus.pending,
    );
  }

  factory UserModel.pendingPolice({
    required String serviceNumber,
    required String ghanaCardId,
  }) {
    return UserModel(
      id: 'pending',
      email: '',
      userType: UserType.police_officer,
      isVerified: false,
      onboardingSubmitted: false,
      verificationStatus: VerificationStatus.pending,
      serviceNumber: serviceNumber,
      ghanaCardId: ghanaCardId,
    );
  }
}
