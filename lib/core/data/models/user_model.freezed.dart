// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  VerificationStatus get verificationStatus =>
      throw _privateConstructorUsedError;
  bool get onboardingSubmitted => throw _privateConstructorUsedError;
  OnboardingStep get onboardingStep => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get ghanaCardId => throw _privateConstructorUsedError;
  String? get ghanaCardFrontUrl => throw _privateConstructorUsedError;
  String? get ghanaCardBackUrl => throw _privateConstructorUsedError;
  String? get selfiePhotoUrl => throw _privateConstructorUsedError;
  String? get serviceNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {String id,
      String email,
      UserType userType,
      bool isVerified,
      VerificationStatus verificationStatus,
      bool onboardingSubmitted,
      OnboardingStep onboardingStep,
      String? firstName,
      String? lastName,
      String? phoneNumber,
      String? ghanaCardId,
      String? ghanaCardFrontUrl,
      String? ghanaCardBackUrl,
      String? selfiePhotoUrl,
      String? serviceNumber,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? userType = null,
    Object? isVerified = null,
    Object? verificationStatus = null,
    Object? onboardingSubmitted = null,
    Object? onboardingStep = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? phoneNumber = freezed,
    Object? ghanaCardId = freezed,
    Object? ghanaCardFrontUrl = freezed,
    Object? ghanaCardBackUrl = freezed,
    Object? selfiePhotoUrl = freezed,
    Object? serviceNumber = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      verificationStatus: null == verificationStatus
          ? _value.verificationStatus
          : verificationStatus // ignore: cast_nullable_to_non_nullable
              as VerificationStatus,
      onboardingSubmitted: null == onboardingSubmitted
          ? _value.onboardingSubmitted
          : onboardingSubmitted // ignore: cast_nullable_to_non_nullable
              as bool,
      onboardingStep: null == onboardingStep
          ? _value.onboardingStep
          : onboardingStep // ignore: cast_nullable_to_non_nullable
              as OnboardingStep,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      ghanaCardId: freezed == ghanaCardId
          ? _value.ghanaCardId
          : ghanaCardId // ignore: cast_nullable_to_non_nullable
              as String?,
      ghanaCardFrontUrl: freezed == ghanaCardFrontUrl
          ? _value.ghanaCardFrontUrl
          : ghanaCardFrontUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      ghanaCardBackUrl: freezed == ghanaCardBackUrl
          ? _value.ghanaCardBackUrl
          : ghanaCardBackUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      selfiePhotoUrl: freezed == selfiePhotoUrl
          ? _value.selfiePhotoUrl
          : selfiePhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceNumber: freezed == serviceNumber
          ? _value.serviceNumber
          : serviceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String email,
      UserType userType,
      bool isVerified,
      VerificationStatus verificationStatus,
      bool onboardingSubmitted,
      OnboardingStep onboardingStep,
      String? firstName,
      String? lastName,
      String? phoneNumber,
      String? ghanaCardId,
      String? ghanaCardFrontUrl,
      String? ghanaCardBackUrl,
      String? selfiePhotoUrl,
      String? serviceNumber,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? userType = null,
    Object? isVerified = null,
    Object? verificationStatus = null,
    Object? onboardingSubmitted = null,
    Object? onboardingStep = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? phoneNumber = freezed,
    Object? ghanaCardId = freezed,
    Object? ghanaCardFrontUrl = freezed,
    Object? ghanaCardBackUrl = freezed,
    Object? selfiePhotoUrl = freezed,
    Object? serviceNumber = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      verificationStatus: null == verificationStatus
          ? _value.verificationStatus
          : verificationStatus // ignore: cast_nullable_to_non_nullable
              as VerificationStatus,
      onboardingSubmitted: null == onboardingSubmitted
          ? _value.onboardingSubmitted
          : onboardingSubmitted // ignore: cast_nullable_to_non_nullable
              as bool,
      onboardingStep: null == onboardingStep
          ? _value.onboardingStep
          : onboardingStep // ignore: cast_nullable_to_non_nullable
              as OnboardingStep,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      ghanaCardId: freezed == ghanaCardId
          ? _value.ghanaCardId
          : ghanaCardId // ignore: cast_nullable_to_non_nullable
              as String?,
      ghanaCardFrontUrl: freezed == ghanaCardFrontUrl
          ? _value.ghanaCardFrontUrl
          : ghanaCardFrontUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      ghanaCardBackUrl: freezed == ghanaCardBackUrl
          ? _value.ghanaCardBackUrl
          : ghanaCardBackUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      selfiePhotoUrl: freezed == selfiePhotoUrl
          ? _value.selfiePhotoUrl
          : selfiePhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceNumber: freezed == serviceNumber
          ? _value.serviceNumber
          : serviceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl(
      {required this.id,
      required this.email,
      required this.userType,
      required this.isVerified,
      required this.verificationStatus,
      required this.onboardingSubmitted,
      this.onboardingStep = OnboardingStep.personalInfo,
      this.firstName,
      this.lastName,
      this.phoneNumber,
      this.ghanaCardId,
      this.ghanaCardFrontUrl,
      this.ghanaCardBackUrl,
      this.selfiePhotoUrl,
      this.serviceNumber,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final UserType userType;
  @override
  final bool isVerified;
  @override
  final VerificationStatus verificationStatus;
  @override
  final bool onboardingSubmitted;
  @override
  @JsonKey()
  final OnboardingStep onboardingStep;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? phoneNumber;
  @override
  final String? ghanaCardId;
  @override
  final String? ghanaCardFrontUrl;
  @override
  final String? ghanaCardBackUrl;
  @override
  final String? selfiePhotoUrl;
  @override
  final String? serviceNumber;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, userType: $userType, isVerified: $isVerified, verificationStatus: $verificationStatus, onboardingSubmitted: $onboardingSubmitted, onboardingStep: $onboardingStep, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, ghanaCardId: $ghanaCardId, ghanaCardFrontUrl: $ghanaCardFrontUrl, ghanaCardBackUrl: $ghanaCardBackUrl, selfiePhotoUrl: $selfiePhotoUrl, serviceNumber: $serviceNumber, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.onboardingSubmitted, onboardingSubmitted) ||
                other.onboardingSubmitted == onboardingSubmitted) &&
            (identical(other.onboardingStep, onboardingStep) ||
                other.onboardingStep == onboardingStep) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.ghanaCardId, ghanaCardId) ||
                other.ghanaCardId == ghanaCardId) &&
            (identical(other.ghanaCardFrontUrl, ghanaCardFrontUrl) ||
                other.ghanaCardFrontUrl == ghanaCardFrontUrl) &&
            (identical(other.ghanaCardBackUrl, ghanaCardBackUrl) ||
                other.ghanaCardBackUrl == ghanaCardBackUrl) &&
            (identical(other.selfiePhotoUrl, selfiePhotoUrl) ||
                other.selfiePhotoUrl == selfiePhotoUrl) &&
            (identical(other.serviceNumber, serviceNumber) ||
                other.serviceNumber == serviceNumber) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      email,
      userType,
      isVerified,
      verificationStatus,
      onboardingSubmitted,
      onboardingStep,
      firstName,
      lastName,
      phoneNumber,
      ghanaCardId,
      ghanaCardFrontUrl,
      ghanaCardBackUrl,
      selfiePhotoUrl,
      serviceNumber,
      createdAt,
      updatedAt);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel(
          {required final String id,
          required final String email,
          required final UserType userType,
          required final bool isVerified,
          required final VerificationStatus verificationStatus,
          required final bool onboardingSubmitted,
          final OnboardingStep onboardingStep,
          final String? firstName,
          final String? lastName,
          final String? phoneNumber,
          final String? ghanaCardId,
          final String? ghanaCardFrontUrl,
          final String? ghanaCardBackUrl,
          final String? selfiePhotoUrl,
          final String? serviceNumber,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get id;
  @override
  String get email;
  @override
  UserType get userType;
  @override
  bool get isVerified;
  @override
  VerificationStatus get verificationStatus;
  @override
  bool get onboardingSubmitted;
  @override
  OnboardingStep get onboardingStep;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get phoneNumber;
  @override
  String? get ghanaCardId;
  @override
  String? get ghanaCardFrontUrl;
  @override
  String? get ghanaCardBackUrl;
  @override
  String? get selfiePhotoUrl;
  @override
  String? get serviceNumber;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
