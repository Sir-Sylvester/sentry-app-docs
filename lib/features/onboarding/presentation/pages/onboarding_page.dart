import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';
import 'package:sentry_ghana/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:sentry_ghana/features/onboarding/presentation/pages/ghana_card_verification_page.dart';
import 'package:sentry_ghana/features/onboarding/presentation/pages/personal_info_page.dart';
import 'package:sentry_ghana/features/onboarding/presentation/pages/selfie_capture_page.dart';
import 'package:sentry_ghana/features/onboarding/presentation/pages/verification_status_page.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  bool _isInitializing = true;
  OnboardingStep? _initialStep;

  @override
  void initState() {
    super.initState();
    // Initialize onboarding state from user data after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final currentUser = ref.read(authStateProvider.notifier).currentUser;
      final authNotifier = ref.read(authStateProvider.notifier);

      // Check if there's an incomplete onboarding process
      final hasIncompleteOnboarding =
          await authNotifier.checkIncompleteOnboarding();

      if (currentUser != null && hasIncompleteOnboarding) {
        // Store the initial step to show the resume message
        _initialStep = currentUser.onboardingStep;
      }

      // Initialize the controller with the current step from the user model
      ref
          .read(onboardingControllerProvider.notifier)
          .initializeFromUserData(currentUser);

      // Add a small delay to ensure smooth transition
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (mounted) {
        setState(() {
          _isInitializing = false;
        });

        // Show resume message if we're resuming from a previous step
        if (hasIncompleteOnboarding &&
            _initialStep != null &&
            _initialStep != OnboardingStep.personalInfo) {
          _showResumeMessage();
        }
      }
    });
  }

  void _showResumeMessage() {
    var stepName = '';
    switch (_initialStep) {
      case OnboardingStep.ghanaCardVerification:
        stepName = 'Ghana Card verification';
      case OnboardingStep.selfieCapture:
        stepName = 'selfie capture';
      case OnboardingStep.verificationStatus:
        stepName = 'verification status';
      default:
        return;
    }

    // Show a snackbar to inform the user they're resuming
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Resuming from $stepName step'),
            backgroundColor: Theme.of(context).colorScheme.primary,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: _isInitializing
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : _buildCurrentStep(onboardingState.currentStep),
      ),
    );
  }

  Widget _buildCurrentStep(OnboardingStep step) {
    switch (step) {
      case OnboardingStep.personalInfo:
        return const PersonalInfoPage();
      case OnboardingStep.ghanaCardVerification:
        return const GhanaCardVerificationPage();
      case OnboardingStep.selfieCapture:
        return const SelfieCapturePage();
      case OnboardingStep.verificationStatus:
      case OnboardingStep.completed:
        return const VerificationStatusPage();
    }
  }
}
