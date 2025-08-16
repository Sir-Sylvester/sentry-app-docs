import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';

// Use the OnboardingStep from UserModel
// enum OnboardingStep {
//   personalInfo,
//   ghanaCardVerification,
//   selfieCapture,
//   verificationStatus,
//   completed,
// }

class OnboardingState {
  const OnboardingState({
    this.currentStep = OnboardingStep.personalInfo,
    this.isLoading = false,
    this.error,
  });
  final OnboardingStep currentStep;
  final bool isLoading;
  final String? error;

  OnboardingState copyWith({
    OnboardingStep? currentStep,
    bool? isLoading,
    String? error,
  }) {
    return OnboardingState(
      currentStep: currentStep ?? this.currentStep,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class OnboardingController extends StateNotifier<OnboardingState> {
  OnboardingController(this._authNotifier) : super(const OnboardingState());
  final AuthNotifier _authNotifier;

  Future<void> moveToPersonalInfo() async {
    state = state.copyWith(
      currentStep: OnboardingStep.personalInfo,
    );
    await _updateOnboardingStep();
  }

  Future<void> moveToGhanaCardVerification() async {
    state = state.copyWith(
      currentStep: OnboardingStep.ghanaCardVerification,
    );
    await _updateOnboardingStep();
  }

  Future<void> moveToSelfieCapture() async {
    state = state.copyWith(
      currentStep: OnboardingStep.selfieCapture,
    );
    await _updateOnboardingStep();
  }

  Future<void> moveToVerificationStatus() async {
    state = state.copyWith(
      currentStep: OnboardingStep.verificationStatus,
    );
    await _updateOnboardingStep();
  }

  Future<void> submitOnboarding() async {
    state = state.copyWith(isLoading: true);

    try {
      // Update onboarding step to completed
      state = state.copyWith(
        currentStep: OnboardingStep.completed,
      );

      await _updateOnboardingStep(isSubmitting: true);

      state = state.copyWith(
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> _updateOnboardingStep({bool isSubmitting = false}) async {
    var retryCount = 0;
    const maxRetries = 3;

    while (retryCount < maxRetries) {
      try {
        await _authNotifier.updateUser(
          onboardingStep: state.currentStep,
          onboardingSubmitted:
              (state.currentStep == OnboardingStep.verificationStatus ||
                      state.currentStep == OnboardingStep.completed ||
                      isSubmitting)
                  ? true
                  : null,
        );

        break;
      } catch (e) {
        retryCount++;

        if (retryCount >= maxRetries) {
          debugPrint(
            'Failed to update onboarding step after $maxRetries attempts: $e',
          );
        } else {
          await Future<void>.delayed(Duration(milliseconds: 500 * retryCount));
        }
      }
    }
  }

  Future<void> nextStep() async {
    OnboardingStep newStep;

    if (state.currentStep == OnboardingStep.personalInfo) {
      newStep = OnboardingStep.ghanaCardVerification;
    } else if (state.currentStep == OnboardingStep.ghanaCardVerification) {
      newStep = OnboardingStep.selfieCapture;
    } else if (state.currentStep == OnboardingStep.selfieCapture) {
      newStep = OnboardingStep.verificationStatus;
    } else {
      return; // No change needed
    }

    state = state.copyWith(currentStep: newStep);

    await _updateOnboardingStep();
  }

  void previousStep() {
    if (state.currentStep == OnboardingStep.ghanaCardVerification) {
      state = state.copyWith(currentStep: OnboardingStep.personalInfo);
    } else if (state.currentStep == OnboardingStep.selfieCapture) {
      state = state.copyWith(currentStep: OnboardingStep.ghanaCardVerification);
    } else if (state.currentStep == OnboardingStep.verificationStatus) {
      state = state.copyWith(currentStep: OnboardingStep.selfieCapture);
    }
  }

  void resetOnboarding() {
    state = const OnboardingState();
  }

  // Initialize onboarding state from user data
  void initializeFromUserData(UserModel? user) {
    if (user == null) return;

    state = OnboardingState(
      currentStep: user.onboardingStep,
    );
  }
}

final onboardingControllerProvider =
    StateNotifierProvider<OnboardingController, OnboardingState>((ref) {
  final authNotifier = ref.watch(authStateProvider.notifier);
  return OnboardingController(authNotifier);
});
