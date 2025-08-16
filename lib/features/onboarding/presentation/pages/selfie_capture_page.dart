import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/services/image_service.dart';
import 'package:sentry_ghana/core/widgets/app_loading_indicator.dart';
import 'package:sentry_ghana/core/widgets/upload_progress_indicator.dart';
import 'package:sentry_ghana/features/onboarding/presentation/controllers/onboarding_controller.dart';

class SelfieCapturePage extends ConsumerStatefulWidget {
  const SelfieCapturePage({super.key});

  @override
  ConsumerState<SelfieCapturePage> createState() => _SelfieCapturePage();
}

class _SelfieCapturePage extends ConsumerState<SelfieCapturePage> {
  File? _selfieImage;
  bool _isUploading = false;
  String? _errorMessage;
  double _uploadProgress = 0;
  String? _selfieUrl;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    // Check if there's already a selfie URL in the current user
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentUser = ref.read(authStateProvider).user;
      if (currentUser?.selfiePhotoUrl != null) {
        setState(() {
          _selfieUrl = currentUser!.selfiePhotoUrl;
        });
      }
    });
  }

  Future<void> _takeSelfie() async {
    setState(() {
      _errorMessage = null;
    });

    final imageService = ref.read(imageServiceProvider);
    final result = await imageService.pickImageFromCamera(
      preferredCameraDevice: CameraDevice.front,
    );

    result.fold(
      (failure) {
        setState(() {
          _errorMessage = failure.when(
            server: (message, _) => message,
            network: (message) => message,
            auth: (message) => message,
            unauthorized: () => 'Unauthorized',
            notFound: (message) => message,
            validation: (message) => message,
            unexpected: (message) => message,
          );
        });
      },
      (file) {
        setState(() {
          _selfieImage = file;
        });
      },
    );
  }

  Future<void> _continueToNextStep() async {
    if (_selfieUrl == null && _selfieImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please take a selfie first'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // If we have a selfie URL but no image, we can proceed directly
    if (_selfieUrl != null && _selfieImage == null) {
      setState(() {
        _isSaving = true;
      });

      try {
        await ref
            .read(onboardingControllerProvider.notifier)
            .moveToVerificationStatus();
      } finally {
        if (mounted) {
          setState(() {
            _isSaving = false;
          });
        }
      }
      return;
    }

    // Otherwise, we need to upload the image first
    setState(() {
      _isUploading = true;
      _errorMessage = null;
      _uploadProgress = 0.0;
    });

    try {
      final imageService = ref.read(imageServiceProvider);
      final userId = ref.read(authStateProvider).user?.id;

      if (userId == null) {
        throw Exception('User ID is not available');
      }

      final result = await imageService.uploadImage(
        imageFile: _selfieImage!,
        path: 'selfies/$userId',
        fileName: 'selfie',
        onProgress: (progress) {
          setState(() {
            _uploadProgress = progress;
          });
        },
      );

      await result.fold(
        (failure) {
          setState(() {
            _errorMessage = failure.when(
              server: (message, _) => message,
              network: (message) => message,
              auth: (message) => message,
              unauthorized: () => 'Unauthorized',
              notFound: (message) => message,
              validation: (message) => message,
              unexpected: (message) => message,
            );
          });
        },
        (imageUrl) async {
          // Save the URL
          _selfieUrl = imageUrl;

          // Update the user data with the selfie URL
          setState(() {
            _isSaving = true;
          });

          try {
            // Update user data
            await ref.read(authStateProvider.notifier).updateUser(
                  selfiePhotoUrl: imageUrl,
                );

            // Move to next step
            await ref
                .read(onboardingControllerProvider.notifier)
                .moveToVerificationStatus();
          } finally {
            if (mounted) {
              setState(() {
                _isSaving = false;
              });
            }
          }
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Error uploading selfie: $e';
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and description
          Text(
            'Take a Selfie',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please take a clear selfie for verification purposes',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 40),

          // Selfie preview or placeholder
          Center(
            child: GestureDetector(
              onTap: _isUploading ? null : _takeSelfie,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest
                      .withOpacity(0.3),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 2,
                  ),
                  image: _selfieImage != null && !_isUploading
                      ? DecorationImage(
                          image: FileImage(_selfieImage!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _isUploading
                    ? Center(
                        child: _uploadProgress > 0
                            ? UploadProgressIndicator(
                                progress: _uploadProgress,
                                label: 'Uploading...',
                              )
                            : AppLoadingIndicator(
                                color: Theme.of(context).colorScheme.primary,
                                size: 40,
                              ),
                      )
                    : _selfieImage == null
                        ? Icon(
                            Icons.camera_alt,
                            size: 64,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Instructions
          Center(
            child: Text(
              _isUploading
                  ? 'Uploading selfie...'
                  : _selfieImage == null
                      ? 'Tap to take a selfie'
                      : 'Tap to retake',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),

          // Error message if any
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Center(
              child: Text(
                _errorMessage!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                textAlign: TextAlign.center,
              ),
            ),
          ],

          const Spacer(),

          // Guidelines
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest
                  .withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Guidelines:',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                _buildGuideline(context, 'Ensure your face is clearly visible'),
                _buildGuideline(context, 'Good lighting is important'),
                _buildGuideline(context, 'Remove sunglasses or hats'),
                _buildGuideline(context, 'Look directly at the camera'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Navigation buttons
          Row(
            children: [
              // Back button
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: OutlinedButton(
                    onPressed: (_isUploading || _isSaving)
                        ? null
                        : () {
                            ref
                                .read(onboardingControllerProvider.notifier)
                                .previousStep();
                          },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Back'),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Continue button
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    onPressed: (_isUploading || _isSaving)
                        ? null
                        : _continueToNextStep,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: _isUploading
                        ? const Text(
                            'Uploading...',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : _isSaving
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(),
                              )
                            : const Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGuideline(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
