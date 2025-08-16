// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginDto _$LoginDtoFromJson(Map<String, dynamic> json) {
  return _LoginDto.fromJson(json);
}

/// @nodoc
mixin _$LoginDto {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;

  /// Serializes this LoginDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginDtoCopyWith<LoginDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginDtoCopyWith<$Res> {
  factory $LoginDtoCopyWith(LoginDto value, $Res Function(LoginDto) then) =
      _$LoginDtoCopyWithImpl<$Res, LoginDto>;
  @useResult
  $Res call({String email, String password, UserType userType});
}

/// @nodoc
class _$LoginDtoCopyWithImpl<$Res, $Val extends LoginDto>
    implements $LoginDtoCopyWith<$Res> {
  _$LoginDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? userType = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginDtoImplCopyWith<$Res>
    implements $LoginDtoCopyWith<$Res> {
  factory _$$LoginDtoImplCopyWith(
          _$LoginDtoImpl value, $Res Function(_$LoginDtoImpl) then) =
      __$$LoginDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String password, UserType userType});
}

/// @nodoc
class __$$LoginDtoImplCopyWithImpl<$Res>
    extends _$LoginDtoCopyWithImpl<$Res, _$LoginDtoImpl>
    implements _$$LoginDtoImplCopyWith<$Res> {
  __$$LoginDtoImplCopyWithImpl(
      _$LoginDtoImpl _value, $Res Function(_$LoginDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? userType = null,
  }) {
    return _then(_$LoginDtoImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginDtoImpl implements _LoginDto {
  const _$LoginDtoImpl(
      {required this.email, required this.password, required this.userType});

  factory _$LoginDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginDtoImplFromJson(json);

  @override
  final String email;
  @override
  final String password;
  @override
  final UserType userType;

  @override
  String toString() {
    return 'LoginDto(email: $email, password: $password, userType: $userType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginDtoImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.userType, userType) ||
                other.userType == userType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, password, userType);

  /// Create a copy of LoginDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginDtoImplCopyWith<_$LoginDtoImpl> get copyWith =>
      __$$LoginDtoImplCopyWithImpl<_$LoginDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginDtoImplToJson(
      this,
    );
  }
}

abstract class _LoginDto implements LoginDto {
  const factory _LoginDto(
      {required final String email,
      required final String password,
      required final UserType userType}) = _$LoginDtoImpl;

  factory _LoginDto.fromJson(Map<String, dynamic> json) =
      _$LoginDtoImpl.fromJson;

  @override
  String get email;
  @override
  String get password;
  @override
  UserType get userType;

  /// Create a copy of LoginDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginDtoImplCopyWith<_$LoginDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SignupDto _$SignupDtoFromJson(Map<String, dynamic> json) {
  return _SignupDto.fromJson(json);
}

/// @nodoc
mixin _$SignupDto {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;
  String? get serviceNumber => throw _privateConstructorUsedError;

  /// Serializes this SignupDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignupDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignupDtoCopyWith<SignupDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignupDtoCopyWith<$Res> {
  factory $SignupDtoCopyWith(SignupDto value, $Res Function(SignupDto) then) =
      _$SignupDtoCopyWithImpl<$Res, SignupDto>;
  @useResult
  $Res call(
      {String email,
      String password,
      UserType userType,
      String? serviceNumber});
}

/// @nodoc
class _$SignupDtoCopyWithImpl<$Res, $Val extends SignupDto>
    implements $SignupDtoCopyWith<$Res> {
  _$SignupDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignupDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? userType = null,
    Object? serviceNumber = freezed,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      serviceNumber: freezed == serviceNumber
          ? _value.serviceNumber
          : serviceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SignupDtoImplCopyWith<$Res>
    implements $SignupDtoCopyWith<$Res> {
  factory _$$SignupDtoImplCopyWith(
          _$SignupDtoImpl value, $Res Function(_$SignupDtoImpl) then) =
      __$$SignupDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String password,
      UserType userType,
      String? serviceNumber});
}

/// @nodoc
class __$$SignupDtoImplCopyWithImpl<$Res>
    extends _$SignupDtoCopyWithImpl<$Res, _$SignupDtoImpl>
    implements _$$SignupDtoImplCopyWith<$Res> {
  __$$SignupDtoImplCopyWithImpl(
      _$SignupDtoImpl _value, $Res Function(_$SignupDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of SignupDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? userType = null,
    Object? serviceNumber = freezed,
  }) {
    return _then(_$SignupDtoImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      serviceNumber: freezed == serviceNumber
          ? _value.serviceNumber
          : serviceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignupDtoImpl implements _SignupDto {
  const _$SignupDtoImpl(
      {required this.email,
      required this.password,
      required this.userType,
      this.serviceNumber});

  factory _$SignupDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignupDtoImplFromJson(json);

  @override
  final String email;
  @override
  final String password;
  @override
  final UserType userType;
  @override
  final String? serviceNumber;

  @override
  String toString() {
    return 'SignupDto(email: $email, password: $password, userType: $userType, serviceNumber: $serviceNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignupDtoImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.serviceNumber, serviceNumber) ||
                other.serviceNumber == serviceNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, email, password, userType, serviceNumber);

  /// Create a copy of SignupDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignupDtoImplCopyWith<_$SignupDtoImpl> get copyWith =>
      __$$SignupDtoImplCopyWithImpl<_$SignupDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignupDtoImplToJson(
      this,
    );
  }
}

abstract class _SignupDto implements SignupDto {
  const factory _SignupDto(
      {required final String email,
      required final String password,
      required final UserType userType,
      final String? serviceNumber}) = _$SignupDtoImpl;

  factory _SignupDto.fromJson(Map<String, dynamic> json) =
      _$SignupDtoImpl.fromJson;

  @override
  String get email;
  @override
  String get password;
  @override
  UserType get userType;
  @override
  String? get serviceNumber;

  /// Create a copy of SignupDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignupDtoImplCopyWith<_$SignupDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VerifyUserDto _$VerifyUserDtoFromJson(Map<String, dynamic> json) {
  return _VerifyUserDto.fromJson(json);
}

/// @nodoc
mixin _$VerifyUserDto {
  String get ghanaCardId => throw _privateConstructorUsedError;
  String get ghanaCardFrontUrl => throw _privateConstructorUsedError;
  String get ghanaCardBackUrl => throw _privateConstructorUsedError;
  String get selfiePhotoUrl => throw _privateConstructorUsedError;

  /// Serializes this VerifyUserDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VerifyUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VerifyUserDtoCopyWith<VerifyUserDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyUserDtoCopyWith<$Res> {
  factory $VerifyUserDtoCopyWith(
          VerifyUserDto value, $Res Function(VerifyUserDto) then) =
      _$VerifyUserDtoCopyWithImpl<$Res, VerifyUserDto>;
  @useResult
  $Res call(
      {String ghanaCardId,
      String ghanaCardFrontUrl,
      String ghanaCardBackUrl,
      String selfiePhotoUrl});
}

/// @nodoc
class _$VerifyUserDtoCopyWithImpl<$Res, $Val extends VerifyUserDto>
    implements $VerifyUserDtoCopyWith<$Res> {
  _$VerifyUserDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VerifyUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ghanaCardId = null,
    Object? ghanaCardFrontUrl = null,
    Object? ghanaCardBackUrl = null,
    Object? selfiePhotoUrl = null,
  }) {
    return _then(_value.copyWith(
      ghanaCardId: null == ghanaCardId
          ? _value.ghanaCardId
          : ghanaCardId // ignore: cast_nullable_to_non_nullable
              as String,
      ghanaCardFrontUrl: null == ghanaCardFrontUrl
          ? _value.ghanaCardFrontUrl
          : ghanaCardFrontUrl // ignore: cast_nullable_to_non_nullable
              as String,
      ghanaCardBackUrl: null == ghanaCardBackUrl
          ? _value.ghanaCardBackUrl
          : ghanaCardBackUrl // ignore: cast_nullable_to_non_nullable
              as String,
      selfiePhotoUrl: null == selfiePhotoUrl
          ? _value.selfiePhotoUrl
          : selfiePhotoUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerifyUserDtoImplCopyWith<$Res>
    implements $VerifyUserDtoCopyWith<$Res> {
  factory _$$VerifyUserDtoImplCopyWith(
          _$VerifyUserDtoImpl value, $Res Function(_$VerifyUserDtoImpl) then) =
      __$$VerifyUserDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String ghanaCardId,
      String ghanaCardFrontUrl,
      String ghanaCardBackUrl,
      String selfiePhotoUrl});
}

/// @nodoc
class __$$VerifyUserDtoImplCopyWithImpl<$Res>
    extends _$VerifyUserDtoCopyWithImpl<$Res, _$VerifyUserDtoImpl>
    implements _$$VerifyUserDtoImplCopyWith<$Res> {
  __$$VerifyUserDtoImplCopyWithImpl(
      _$VerifyUserDtoImpl _value, $Res Function(_$VerifyUserDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of VerifyUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ghanaCardId = null,
    Object? ghanaCardFrontUrl = null,
    Object? ghanaCardBackUrl = null,
    Object? selfiePhotoUrl = null,
  }) {
    return _then(_$VerifyUserDtoImpl(
      ghanaCardId: null == ghanaCardId
          ? _value.ghanaCardId
          : ghanaCardId // ignore: cast_nullable_to_non_nullable
              as String,
      ghanaCardFrontUrl: null == ghanaCardFrontUrl
          ? _value.ghanaCardFrontUrl
          : ghanaCardFrontUrl // ignore: cast_nullable_to_non_nullable
              as String,
      ghanaCardBackUrl: null == ghanaCardBackUrl
          ? _value.ghanaCardBackUrl
          : ghanaCardBackUrl // ignore: cast_nullable_to_non_nullable
              as String,
      selfiePhotoUrl: null == selfiePhotoUrl
          ? _value.selfiePhotoUrl
          : selfiePhotoUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyUserDtoImpl implements _VerifyUserDto {
  const _$VerifyUserDtoImpl(
      {required this.ghanaCardId,
      required this.ghanaCardFrontUrl,
      required this.ghanaCardBackUrl,
      required this.selfiePhotoUrl});

  factory _$VerifyUserDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyUserDtoImplFromJson(json);

  @override
  final String ghanaCardId;
  @override
  final String ghanaCardFrontUrl;
  @override
  final String ghanaCardBackUrl;
  @override
  final String selfiePhotoUrl;

  @override
  String toString() {
    return 'VerifyUserDto(ghanaCardId: $ghanaCardId, ghanaCardFrontUrl: $ghanaCardFrontUrl, ghanaCardBackUrl: $ghanaCardBackUrl, selfiePhotoUrl: $selfiePhotoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyUserDtoImpl &&
            (identical(other.ghanaCardId, ghanaCardId) ||
                other.ghanaCardId == ghanaCardId) &&
            (identical(other.ghanaCardFrontUrl, ghanaCardFrontUrl) ||
                other.ghanaCardFrontUrl == ghanaCardFrontUrl) &&
            (identical(other.ghanaCardBackUrl, ghanaCardBackUrl) ||
                other.ghanaCardBackUrl == ghanaCardBackUrl) &&
            (identical(other.selfiePhotoUrl, selfiePhotoUrl) ||
                other.selfiePhotoUrl == selfiePhotoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ghanaCardId, ghanaCardFrontUrl,
      ghanaCardBackUrl, selfiePhotoUrl);

  /// Create a copy of VerifyUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyUserDtoImplCopyWith<_$VerifyUserDtoImpl> get copyWith =>
      __$$VerifyUserDtoImplCopyWithImpl<_$VerifyUserDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyUserDtoImplToJson(
      this,
    );
  }
}

abstract class _VerifyUserDto implements VerifyUserDto {
  const factory _VerifyUserDto(
      {required final String ghanaCardId,
      required final String ghanaCardFrontUrl,
      required final String ghanaCardBackUrl,
      required final String selfiePhotoUrl}) = _$VerifyUserDtoImpl;

  factory _VerifyUserDto.fromJson(Map<String, dynamic> json) =
      _$VerifyUserDtoImpl.fromJson;

  @override
  String get ghanaCardId;
  @override
  String get ghanaCardFrontUrl;
  @override
  String get ghanaCardBackUrl;
  @override
  String get selfiePhotoUrl;

  /// Create a copy of VerifyUserDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyUserDtoImplCopyWith<_$VerifyUserDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateUserDto _$UpdateUserDtoFromJson(Map<String, dynamic> json) {
  return _UpdateUserDto.fromJson(json);
}

/// @nodoc
mixin _$UpdateUserDto {
  String get email => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String get ghanaCard => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;
  String? get serviceNumber => throw _privateConstructorUsedError;

  /// Serializes this UpdateUserDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateUserDtoCopyWith<UpdateUserDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateUserDtoCopyWith<$Res> {
  factory $UpdateUserDtoCopyWith(
          UpdateUserDto value, $Res Function(UpdateUserDto) then) =
      _$UpdateUserDtoCopyWithImpl<$Res, UpdateUserDto>;
  @useResult
  $Res call(
      {String email,
      String firstName,
      String lastName,
      String phoneNumber,
      String ghanaCard,
      UserType userType,
      String? serviceNumber});
}

/// @nodoc
class _$UpdateUserDtoCopyWithImpl<$Res, $Val extends UpdateUserDto>
    implements $UpdateUserDtoCopyWith<$Res> {
  _$UpdateUserDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? phoneNumber = null,
    Object? ghanaCard = null,
    Object? userType = null,
    Object? serviceNumber = freezed,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      ghanaCard: null == ghanaCard
          ? _value.ghanaCard
          : ghanaCard // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      serviceNumber: freezed == serviceNumber
          ? _value.serviceNumber
          : serviceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateUserDtoImplCopyWith<$Res>
    implements $UpdateUserDtoCopyWith<$Res> {
  factory _$$UpdateUserDtoImplCopyWith(
          _$UpdateUserDtoImpl value, $Res Function(_$UpdateUserDtoImpl) then) =
      __$$UpdateUserDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String firstName,
      String lastName,
      String phoneNumber,
      String ghanaCard,
      UserType userType,
      String? serviceNumber});
}

/// @nodoc
class __$$UpdateUserDtoImplCopyWithImpl<$Res>
    extends _$UpdateUserDtoCopyWithImpl<$Res, _$UpdateUserDtoImpl>
    implements _$$UpdateUserDtoImplCopyWith<$Res> {
  __$$UpdateUserDtoImplCopyWithImpl(
      _$UpdateUserDtoImpl _value, $Res Function(_$UpdateUserDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? phoneNumber = null,
    Object? ghanaCard = null,
    Object? userType = null,
    Object? serviceNumber = freezed,
  }) {
    return _then(_$UpdateUserDtoImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      ghanaCard: null == ghanaCard
          ? _value.ghanaCard
          : ghanaCard // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      serviceNumber: freezed == serviceNumber
          ? _value.serviceNumber
          : serviceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateUserDtoImpl implements _UpdateUserDto {
  const _$UpdateUserDtoImpl(
      {required this.email,
      required this.firstName,
      required this.lastName,
      required this.phoneNumber,
      required this.ghanaCard,
      required this.userType,
      this.serviceNumber});

  factory _$UpdateUserDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateUserDtoImplFromJson(json);

  @override
  final String email;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String phoneNumber;
  @override
  final String ghanaCard;
  @override
  final UserType userType;
  @override
  final String? serviceNumber;

  @override
  String toString() {
    return 'UpdateUserDto(email: $email, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, ghanaCard: $ghanaCard, userType: $userType, serviceNumber: $serviceNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserDtoImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.ghanaCard, ghanaCard) ||
                other.ghanaCard == ghanaCard) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.serviceNumber, serviceNumber) ||
                other.serviceNumber == serviceNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, firstName, lastName,
      phoneNumber, ghanaCard, userType, serviceNumber);

  /// Create a copy of UpdateUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserDtoImplCopyWith<_$UpdateUserDtoImpl> get copyWith =>
      __$$UpdateUserDtoImplCopyWithImpl<_$UpdateUserDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateUserDtoImplToJson(
      this,
    );
  }
}

abstract class _UpdateUserDto implements UpdateUserDto {
  const factory _UpdateUserDto(
      {required final String email,
      required final String firstName,
      required final String lastName,
      required final String phoneNumber,
      required final String ghanaCard,
      required final UserType userType,
      final String? serviceNumber}) = _$UpdateUserDtoImpl;

  factory _UpdateUserDto.fromJson(Map<String, dynamic> json) =
      _$UpdateUserDtoImpl.fromJson;

  @override
  String get email;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get phoneNumber;
  @override
  String get ghanaCard;
  @override
  UserType get userType;
  @override
  String? get serviceNumber;

  /// Create a copy of UpdateUserDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserDtoImplCopyWith<_$UpdateUserDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ResetPasswordDto _$ResetPasswordDtoFromJson(Map<String, dynamic> json) {
  return _ResetPasswordDto.fromJson(json);
}

/// @nodoc
mixin _$ResetPasswordDto {
  String get email => throw _privateConstructorUsedError;

  /// Serializes this ResetPasswordDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ResetPasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResetPasswordDtoCopyWith<ResetPasswordDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResetPasswordDtoCopyWith<$Res> {
  factory $ResetPasswordDtoCopyWith(
          ResetPasswordDto value, $Res Function(ResetPasswordDto) then) =
      _$ResetPasswordDtoCopyWithImpl<$Res, ResetPasswordDto>;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$ResetPasswordDtoCopyWithImpl<$Res, $Val extends ResetPasswordDto>
    implements $ResetPasswordDtoCopyWith<$Res> {
  _$ResetPasswordDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResetPasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ResetPasswordDtoImplCopyWith<$Res>
    implements $ResetPasswordDtoCopyWith<$Res> {
  factory _$$ResetPasswordDtoImplCopyWith(_$ResetPasswordDtoImpl value,
          $Res Function(_$ResetPasswordDtoImpl) then) =
      __$$ResetPasswordDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email});
}

/// @nodoc
class __$$ResetPasswordDtoImplCopyWithImpl<$Res>
    extends _$ResetPasswordDtoCopyWithImpl<$Res, _$ResetPasswordDtoImpl>
    implements _$$ResetPasswordDtoImplCopyWith<$Res> {
  __$$ResetPasswordDtoImplCopyWithImpl(_$ResetPasswordDtoImpl _value,
      $Res Function(_$ResetPasswordDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of ResetPasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_$ResetPasswordDtoImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ResetPasswordDtoImpl implements _ResetPasswordDto {
  const _$ResetPasswordDtoImpl({required this.email});

  factory _$ResetPasswordDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResetPasswordDtoImplFromJson(json);

  @override
  final String email;

  @override
  String toString() {
    return 'ResetPasswordDto(email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResetPasswordDtoImpl &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email);

  /// Create a copy of ResetPasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResetPasswordDtoImplCopyWith<_$ResetPasswordDtoImpl> get copyWith =>
      __$$ResetPasswordDtoImplCopyWithImpl<_$ResetPasswordDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ResetPasswordDtoImplToJson(
      this,
    );
  }
}

abstract class _ResetPasswordDto implements ResetPasswordDto {
  const factory _ResetPasswordDto({required final String email}) =
      _$ResetPasswordDtoImpl;

  factory _ResetPasswordDto.fromJson(Map<String, dynamic> json) =
      _$ResetPasswordDtoImpl.fromJson;

  @override
  String get email;

  /// Create a copy of ResetPasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResetPasswordDtoImplCopyWith<_$ResetPasswordDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdatePasswordDto _$UpdatePasswordDtoFromJson(Map<String, dynamic> json) {
  return _UpdatePasswordDto.fromJson(json);
}

/// @nodoc
mixin _$UpdatePasswordDto {
  String get token => throw _privateConstructorUsedError;
  String get newPassword => throw _privateConstructorUsedError;

  /// Serializes this UpdatePasswordDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdatePasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdatePasswordDtoCopyWith<UpdatePasswordDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdatePasswordDtoCopyWith<$Res> {
  factory $UpdatePasswordDtoCopyWith(
          UpdatePasswordDto value, $Res Function(UpdatePasswordDto) then) =
      _$UpdatePasswordDtoCopyWithImpl<$Res, UpdatePasswordDto>;
  @useResult
  $Res call({String token, String newPassword});
}

/// @nodoc
class _$UpdatePasswordDtoCopyWithImpl<$Res, $Val extends UpdatePasswordDto>
    implements $UpdatePasswordDtoCopyWith<$Res> {
  _$UpdatePasswordDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdatePasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? newPassword = null,
  }) {
    return _then(_value.copyWith(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdatePasswordDtoImplCopyWith<$Res>
    implements $UpdatePasswordDtoCopyWith<$Res> {
  factory _$$UpdatePasswordDtoImplCopyWith(_$UpdatePasswordDtoImpl value,
          $Res Function(_$UpdatePasswordDtoImpl) then) =
      __$$UpdatePasswordDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String token, String newPassword});
}

/// @nodoc
class __$$UpdatePasswordDtoImplCopyWithImpl<$Res>
    extends _$UpdatePasswordDtoCopyWithImpl<$Res, _$UpdatePasswordDtoImpl>
    implements _$$UpdatePasswordDtoImplCopyWith<$Res> {
  __$$UpdatePasswordDtoImplCopyWithImpl(_$UpdatePasswordDtoImpl _value,
      $Res Function(_$UpdatePasswordDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdatePasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? newPassword = null,
  }) {
    return _then(_$UpdatePasswordDtoImpl(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdatePasswordDtoImpl implements _UpdatePasswordDto {
  const _$UpdatePasswordDtoImpl(
      {required this.token, required this.newPassword});

  factory _$UpdatePasswordDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdatePasswordDtoImplFromJson(json);

  @override
  final String token;
  @override
  final String newPassword;

  @override
  String toString() {
    return 'UpdatePasswordDto(token: $token, newPassword: $newPassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePasswordDtoImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.newPassword, newPassword) ||
                other.newPassword == newPassword));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token, newPassword);

  /// Create a copy of UpdatePasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePasswordDtoImplCopyWith<_$UpdatePasswordDtoImpl> get copyWith =>
      __$$UpdatePasswordDtoImplCopyWithImpl<_$UpdatePasswordDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdatePasswordDtoImplToJson(
      this,
    );
  }
}

abstract class _UpdatePasswordDto implements UpdatePasswordDto {
  const factory _UpdatePasswordDto(
      {required final String token,
      required final String newPassword}) = _$UpdatePasswordDtoImpl;

  factory _UpdatePasswordDto.fromJson(Map<String, dynamic> json) =
      _$UpdatePasswordDtoImpl.fromJson;

  @override
  String get token;
  @override
  String get newPassword;

  /// Create a copy of UpdatePasswordDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePasswordDtoImplCopyWith<_$UpdatePasswordDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
