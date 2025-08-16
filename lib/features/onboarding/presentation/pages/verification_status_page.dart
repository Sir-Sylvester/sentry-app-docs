import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';
import 'package:sentry_ghana/features/onboarding/presentation/controllers/onboarding_controller.dart';

class VerificationStatusPage extends ConsumerStatefulWidget {
  const VerificationStatusPage({super.key});

  @override
  ConsumerState<VerificationStatusPage> createState() =>
      _VerificationStatusPageState();
}

class _VerificationStatusPageState
    extends ConsumerState<VerificationStatusPage> {
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(authStateProvider).user;
    final verificationStatus =
        currentUser?.verificationStatus ?? VerificationStatus.pending;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verification Status'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              _buildVerificationStatusIcon(verificationStatus),
              const SizedBox(height: 24),
              _buildVerificationTitle(verificationStatus),
              const SizedBox(height: 16),
              _buildVerificationDescription(verificationStatus),
              const Spacer(),
              _buildActionButton(verificationStatus),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerificationStatusIcon(VerificationStatus status) {
    IconData iconData;
    Color iconColor;

    switch (status) {
      case VerificationStatus.pending:
        iconData = Icons.pending_outlined;
        iconColor = Colors.orange;
      case VerificationStatus.verified:
        iconData = Icons.check_circle_outline;
        iconColor = Colors.green;
      case VerificationStatus.rejected:
        iconData = Icons.cancel_outlined;
        iconColor = Colors.red;
    }

    return Center(
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          iconData,
          size: 60,
          color: iconColor,
        ),
      ),
    );
  }

  Widget _buildVerificationTitle(VerificationStatus status) {
    String title;

    switch (status) {
      case VerificationStatus.pending:
        title = 'Verification Pending';
      case VerificationStatus.verified:
        title = 'Verification Successful';
      case VerificationStatus.rejected:
        title = 'Verification Failed';
    }

    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildVerificationDescription(VerificationStatus status) {
    String description;

    switch (status) {
      case VerificationStatus.pending:
        description =
            'Your verification is being processed. This usually takes 24-48 hours. We will notify you once the verification is complete.';
      case VerificationStatus.verified:
        description =
            'Your identity has been successfully verified. You now have full access to all features of the app.';
      case VerificationStatus.rejected:
        description =
            'We could not verify your identity with the provided information. Please check your details and try again.';
    }

    return Text(
      description,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.grey[600],
          ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildActionButton(VerificationStatus status) {
    String buttonText;
    VoidCallback onPressed;

    switch (status) {
      case VerificationStatus.pending:
        buttonText = 'Go to Home';
        onPressed = _goToHome;
      case VerificationStatus.verified:
        buttonText = 'Continue to App';
        onPressed = _goToHome;
      case VerificationStatus.rejected:
        buttonText = 'Try Again';
        onPressed = _submitOnboarding;
    }

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isSubmitting ? null : onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
        ),
        child: _isSubmitting
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                ),
              )
            : Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Future<void> _goToHome() async {
    await ref.read(authStateProvider.notifier).updateUser(
          isCompleteOnboarding: true,
        );
  }

  Future<void> _submitOnboarding() async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      // Submit onboarding data using the onboarding controller
      await ref.read(onboardingControllerProvider.notifier).submitOnboarding();

      // Get current user data
      final currentUser = ref.read(authStateProvider).user;

      // Check if all required fields are provided
      if (currentUser == null ||
          currentUser.firstName == null ||
          currentUser.lastName == null ||
          currentUser.phoneNumber == null ||
          currentUser.ghanaCardId == null ||
          currentUser.ghanaCardFrontUrl == null ||
          currentUser.ghanaCardBackUrl == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Missing required information. Please complete all steps.',
            ),
            backgroundColor: Colors.red,
          ),
        );
        setState(() {
          _isSubmitting = false;
        });
        return;
      }

      // For citizens, we need to ensure they have a selfie photo
      if (currentUser.userType == UserType.citizen &&
          currentUser.selfiePhotoUrl == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Missing selfie photo. Please complete all steps.'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() {
          _isSubmitting = false;
        });
        return;
      }

      // Update user profile with onboarding data
      await ref.read(authStateProvider.notifier).updateUser(
            firstName: currentUser.firstName,
            lastName: currentUser.lastName,
            phoneNumber: currentUser.phoneNumber,
            ghanaCardId: currentUser.ghanaCardId,
            ghanaCardFrontUrl: currentUser.ghanaCardFrontUrl,
            ghanaCardBackUrl: currentUser.ghanaCardBackUrl,
            selfiePhotoUrl: currentUser.selfiePhotoUrl,
            isCompleteOnboarding: true,
          );

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Verification submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      // Show error message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }
}
