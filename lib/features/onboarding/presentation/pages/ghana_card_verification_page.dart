import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/services/image_service.dart';
import 'package:sentry_ghana/core/widgets/app_loading_indicator.dart';
import 'package:sentry_ghana/core/widgets/upload_progress_indicator.dart';
import 'package:sentry_ghana/features/onboarding/presentation/controllers/onboarding_controller.dart';

class GhanaCardVerificationPage extends ConsumerStatefulWidget {
  const GhanaCardVerificationPage({super.key});

  @override
  ConsumerState<GhanaCardVerificationPage> createState() =>
      _GhanaCardVerificationPageState();
}

class _GhanaCardVerificationPageState
    extends ConsumerState<GhanaCardVerificationPage> {
  final _formKey = GlobalKey<FormState>();
  final _ghanaCardIdController = TextEditingController();

  // Image files and URLs
  File? _frontCardFile;
  File? _backCardFile;
  String? _frontCardUrl;
  String? _backCardUrl;

  String? _errorMessage;
  bool _isUploadingFront = false;
  bool _isUploadingBack = false;

  // Upload progress (0.0 to 1.0)
  double _frontUploadProgress = 0.0;
  double _backUploadProgress = 0.0;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    // Prefill form if data exists
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentUser = ref.read(authStateProvider).user;
      if (currentUser?.ghanaCardId != null) {
        _ghanaCardIdController.text = currentUser!.ghanaCardId!;
      }
      _frontCardUrl = currentUser?.ghanaCardFrontUrl;
      _backCardUrl = currentUser?.ghanaCardBackUrl;
    });
  }

  @override
  void dispose() {
    _ghanaCardIdController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadImage(String type) async {
    setState(() {
      _errorMessage = null;
      if (type == 'front') {
        _frontUploadProgress = 0.0;
      } else {
        _backUploadProgress = 0.0;
      }
    });

    final imageService = ref.read(imageServiceProvider);
    final userId = ref.read(authStateProvider).user?.id;

    if (userId == null) {
      setState(() {
        _errorMessage = 'User ID is not available. Please try again later.';
      });
      return;
    }

    // Pick image from gallery
    final pickResult = await imageService.pickImageFromGallery(
      imageQuality: 80,
    );

    pickResult.fold(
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
      (file) async {
        // Set the file in state
        setState(() {
          if (type == 'front') {
            _frontCardFile = file;
            _isUploadingFront = true;
          } else {
            _backCardFile = file;
            _isUploadingBack = true;
          }
        });

        // Upload the image with progress tracking
        final uploadResult = await imageService.uploadImage(
          imageFile: file,
          path: 'ghana_cards/$userId',
          fileName: 'ghana_card_$type',
          onProgress: (progress) {
            setState(() {
              if (type == 'front') {
                _frontUploadProgress = progress;
              } else {
                _backUploadProgress = progress;
              }
            });
          },
        );

        uploadResult.fold(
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

              if (type == 'front') {
                _isUploadingFront = false;
              } else {
                _isUploadingBack = false;
              }
            });
          },
          (url) {
            setState(() {
              if (type == 'front') {
                _frontCardUrl = url;
                _isUploadingFront = false;
              } else {
                _backCardUrl = url;
                _isUploadingBack = false;
              }
            });
          },
        );
      },
    );
  }

  Future<void> _continueToNextStep() async {
    if (!_formKey.currentState!.validate() ||
        _frontCardUrl == null ||
        _backCardUrl == null) {
      // Show error if any required field is missing
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // First update the user data
      await ref.read(authStateProvider.notifier).updateUser(
            ghanaCardId: _ghanaCardIdController.text.trim(),
            ghanaCardFrontUrl: _frontCardUrl!,
            ghanaCardBackUrl: _backCardUrl!,
          );

      // Then move to the next step
      await ref
          .read(onboardingControllerProvider.notifier)
          .moveToSelfieCapture();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving data: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and description
            Text(
              'Ghana Card Verification',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please provide your Ghana card details for verification',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 24),

            // Ghana Card ID field
            TextFormField(
              controller: _ghanaCardIdController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: 'Ghana Card ID',
                hintText: 'Enter your Ghana Card ID number',
                prefixIcon: const Icon(Icons.credit_card),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest
                    .withOpacity(0.3),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Ghana Card ID';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Upload sections
            Text(
              'Document Upload',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),

            // Error message if any
            if (_errorMessage != null) ...[
              Text(
                _errorMessage!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
              ),
              const SizedBox(height: 16),
            ],

            // Upload Ghana Card Front
            _buildUploadSection(
              title: 'Ghana Card (Front)',
              imageFile: _frontCardFile,
              imageUrl: _frontCardUrl,
              onTap: () => _pickAndUploadImage('front'),
              isUploading: _isUploadingFront,
              uploadProgress: _frontUploadProgress,
            ),
            const SizedBox(height: 16),

            // Upload Ghana Card Back
            _buildUploadSection(
              title: 'Ghana Card (Back)',
              imageFile: _backCardFile,
              imageUrl: _backCardUrl,
              onTap: () => _pickAndUploadImage('back'),
              isUploading: _isUploadingBack,
              uploadProgress: _backUploadProgress,
            ),

            const Spacer(),

            // Navigation buttons
            Row(
              children: [
                // Back button
                Expanded(
                  child: SizedBox(
                    height: 56,
                    child: OutlinedButton(
                      onPressed: () {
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
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed:
                          (_isUploadingFront || _isUploadingBack || _isSaving)
                              ? null
                              : _continueToNextStep,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: _isSaving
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
      ),
    );
  }

  Widget _buildUploadSection({
    required String title,
    File? imageFile,
    String? imageUrl,
    required VoidCallback onTap,
    required bool isUploading,
    required double uploadProgress,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: isUploading ? null : onTap,
          child: Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest
                  .withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.outline,
                width: 1,
              ),
              image: imageFile != null
                  ? DecorationImage(
                      image: FileImage(imageFile),
                      fit: BoxFit.cover,
                    )
                  : imageUrl != null
                      ? DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
            ),
            child: isUploading
                ? Center(
                    child: uploadProgress > 0
                        ? UploadProgressIndicator(
                            progress: uploadProgress,
                            size: 60,
                            label: 'Uploading...',
                          )
                        : AppLoadingIndicator(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                  )
                : (imageFile == null && imageUrl == null)
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.upload_file,
                              size: 32,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap to upload',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      )
                    : null,
          ),
        ),
      ],
    );
  }
}
