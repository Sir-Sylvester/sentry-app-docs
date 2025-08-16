import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_ghana/core/data/datasources/local_storage_service.dart';
import 'package:sentry_ghana/core/data/dto/auth_dto.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';
import 'package:sentry_ghana/core/data/repositories/auth_repository.dart';
import 'package:sentry_ghana/core/data/repositories/auth_repository_interface.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Providers
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return AuthRepository(supabaseClient);
});

// Auth State
class AuthState {
  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
  });
  final AuthStatus status;
  final UserModel? user;

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }
}

enum AuthStatus {
  initial,
  authenticated,
  unauthenticated,
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(
    this._authRepository,
    this._localStorageService,
  ) : super(
          AuthState(
            status: _localStorageService.isAuthenticated()
                ? AuthStatus.authenticated
                : AuthStatus.unauthenticated,
            user: _localStorageService.getUser(),
          ),
        );

  final IAuthRepository _authRepository;
  final LocalStorageService _localStorageService;

  UserModel? get currentUser => state.user;

  Future<void> checkAuthStatus() async {
    final result = await _authRepository.isAuthenticated();

    result.fold(
      (failure) => state = const AuthState(status: AuthStatus.unauthenticated),
      (isAuthenticated) {
        if (isAuthenticated) {
          final user = _localStorageService.getUser();
          state = AuthState(status: AuthStatus.authenticated, user: user);
          _loadCurrentUser();
        } else {
          state = const AuthState(status: AuthStatus.unauthenticated);
        }
      },
    );
  }

  Future<void> _loadCurrentUser() async {
    final result = await _authRepository.getCurrentUser();

    result.fold(
      (failure) {
        state = const AuthState(status: AuthStatus.unauthenticated);
      },
      (user) {
        if (user != null) {
          state = AuthState(status: AuthStatus.authenticated, user: user);
          _localStorageService.saveUser(user);
        } else {
          state = const AuthState(status: AuthStatus.unauthenticated);
        }
      },
    );
  }

  Future<String?> login(String email, String password) async {
    final result = await _authRepository.login(
      LoginDto(
        email: email,
        password: password,
        userType: UserType.citizen,
      ),
    );

    return result.fold(
      (failure) {
        state = const AuthState(status: AuthStatus.unauthenticated);
        return failure.when(
          server: (message, _) => message,
          network: (message) => message,
          auth: (message) => message,
          unauthorized: () => 'Unauthorized access',
          notFound: (message) => message,
          validation: (message) => message,
          unexpected: (message) => message,
        );
      },
      (user) {
        state = AuthState(status: AuthStatus.authenticated, user: user);
        _localStorageService
          ..saveUser(user)
          ..setAuthenticated(true);
        return null;
      },
    );
  }

  Future<String?> signup(
    String email,
    String password,
  ) async {
    final result = await _authRepository.signup(
      SignupDto(
        email: email,
        password: password,
        userType: UserType.citizen,
      ),
    );

    return result.fold(
      (failure) {
        state = const AuthState(status: AuthStatus.unauthenticated);
        return failure.when(
          server: (message, _) => message,
          network: (message) => message,
          auth: (message) => message,
          unauthorized: () => 'Unauthorized access',
          notFound: (message) => message,
          validation: (message) => message,
          unexpected: (message) => message,
        );
      },
      (user) {
        state = AuthState(status: AuthStatus.authenticated, user: user);
        _localStorageService
          ..saveUser(user)
          ..setAuthenticated(true);
        return null;
      },
    );
  }

  Future<void> logout() async {
    final result = await _authRepository.logout();

    result.fold(
      (failure) {
        // Even on failure, we clear local data
        _cleanupOnLogout();
      },
      (_) {
        _cleanupOnLogout();
      },
    );
  }

  void _cleanupOnLogout() {
    _localStorageService.clearAllData();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  Future<bool> resetPassword(String email) async {
    final result = await _authRepository.resetPassword(
      ResetPasswordDto(email: email),
    );

    return result.fold(
      (failure) => false,
      (_) => true,
    );
  }

  Future<void> updateUser({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? ghanaCardId,
    String? ghanaCardFrontUrl,
    String? ghanaCardBackUrl,
    String? selfiePhotoUrl,
    OnboardingStep? onboardingStep,
    bool? isVerified,
    bool? onboardingSubmitted,
    VerificationStatus? verificationStatus,
    bool isCompleteOnboarding = false,
  }) async {
    if (currentUser == null) {
      return;
    }

    if (isCompleteOnboarding) {
      onboardingStep = OnboardingStep.completed;
      isVerified = true;
      onboardingSubmitted = true;
      verificationStatus = VerificationStatus.pending;
    }

    final updatedUser = currentUser!.copyWith(
      firstName: firstName ?? currentUser!.firstName,
      lastName: lastName ?? currentUser!.lastName,
      phoneNumber: phoneNumber ?? currentUser!.phoneNumber,
      ghanaCardId: ghanaCardId ?? currentUser!.ghanaCardId,
      ghanaCardFrontUrl: ghanaCardFrontUrl ?? currentUser!.ghanaCardFrontUrl,
      ghanaCardBackUrl: ghanaCardBackUrl ?? currentUser!.ghanaCardBackUrl,
      selfiePhotoUrl: selfiePhotoUrl ?? currentUser!.selfiePhotoUrl,
      isVerified: isVerified ?? currentUser!.isVerified,
      onboardingSubmitted:
          onboardingSubmitted ?? currentUser!.onboardingSubmitted,
      verificationStatus: verificationStatus ?? currentUser!.verificationStatus,
      onboardingStep: onboardingStep ?? currentUser!.onboardingStep,
      updatedAt: DateTime.now(),
    );

    try {
      final updateMap = <String, dynamic>{
        'updated_at': updatedUser.updatedAt?.toIso8601String(),
      };

      if (firstName != null || isCompleteOnboarding) {
        updateMap['first_name'] = updatedUser.firstName;
      }
      if (lastName != null || isCompleteOnboarding) {
        updateMap['last_name'] = updatedUser.lastName;
      }
      if (phoneNumber != null || isCompleteOnboarding) {
        updateMap['phone_number'] = updatedUser.phoneNumber;
      }
      if (ghanaCardId != null || isCompleteOnboarding) {
        updateMap['ghana_card_id'] = updatedUser.ghanaCardId;
      }
      if (ghanaCardFrontUrl != null || isCompleteOnboarding) {
        updateMap['ghana_card_front_url'] = updatedUser.ghanaCardFrontUrl;
      }
      if (ghanaCardBackUrl != null || isCompleteOnboarding) {
        updateMap['ghana_card_back_url'] = updatedUser.ghanaCardBackUrl;
      }
      if (selfiePhotoUrl != null || isCompleteOnboarding) {
        updateMap['selfie_photo_url'] = updatedUser.selfiePhotoUrl;
      }

      if (onboardingStep != null || isCompleteOnboarding) {
        updateMap['onboarding_step'] = updatedUser.onboardingStep.name;
      }
      if (isVerified != null || isCompleteOnboarding) {
        updateMap['is_verified'] = updatedUser.isVerified;
      }
      if (onboardingSubmitted != null || isCompleteOnboarding) {
        updateMap['onboarding_submitted'] = updatedUser.onboardingSubmitted;
      }
      if (verificationStatus != null || isCompleteOnboarding) {
        updateMap['verification_status'] = updatedUser.verificationStatus.name;
      }

      final supabaseClient = Supabase.instance.client;
      await supabaseClient
          .from('users')
          .update(updateMap)
          .eq('id', updatedUser.id);
    } catch (e) {
      debugPrint('Error updating user data in database: $e');
      rethrow;
    }

    state = AuthState(status: AuthStatus.authenticated, user: updatedUser);
    await _localStorageService.saveUser(updatedUser);
  }

  Future<bool> checkIncompleteOnboarding() async {
    if (currentUser == null) {
      return false;
    }

    if (currentUser!.onboardingSubmitted) {
      return false;
    }

    if (currentUser!.onboardingStep != OnboardingStep.personalInfo) {
      return true;
    }

    return currentUser!.firstName != null ||
        currentUser!.lastName != null ||
        currentUser!.phoneNumber != null ||
        currentUser!.ghanaCardId != null ||
        currentUser!.ghanaCardFrontUrl != null ||
        currentUser!.ghanaCardBackUrl != null ||
        currentUser!.selfiePhotoUrl != null;
  }

  Future<bool?> verifyPoliceServiceNumber(String serviceNumber) async {
    final result = await _authRepository.verifyServiceNumber(serviceNumber);

    return result.fold(
      (failure) => throw Exception(failure),
      (r) => r,
    );
  }

  Future<String?> initiatePoliceAuth(
    String serviceNumber,
    String email,
    String ghanaCardId,
  ) async {
    final result = await _authRepository.initiatePoliceAuth(
      serviceNumber,
      email,
      ghanaCardId,
    );

    return result.fold(
      (failure) => failure.maybeWhen(
        auth: (message) => message,
        network: (message) => message,
        unexpected: (message) => message,
        orElse: () => 'An unexpected error occurred',
      ),
      (_) => null,
    );
  }

  Future<String?> completePoliceAuth(
    String token,
    String password,
    UserModel user,
  ) async {
    final result = await _authRepository.completePoliceAuth(
      token,
      password,
      user,
    );

    return result.fold(
      (failure) => failure.maybeWhen(
        auth: (message) => message,
        network: (message) => message,
        unexpected: (message) => message,
        orElse: () => 'An unexpected error occurred',
      ),
      (user) {
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
        );
        _localStorageService
          ..saveUser(user)
          ..setAuthenticated(true);
        return null;
      },
    );
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final localStorageService = ref.watch(localStorageServiceProvider);
  return AuthNotifier(authRepository, localStorageService);
});
