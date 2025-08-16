import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sentry_ghana/core/application/providers/storage_provider.dart';
import 'package:sentry_ghana/core/data/models/failure.dart';
import 'package:sentry_ghana/core/data/repositories/storage_repository_interface.dart';
import 'package:uuid/uuid.dart';

class ImageService {
  final Ref _ref;
  final ImagePicker _picker = ImagePicker();

  ImageService(this._ref);

  /// Pick an image from the camera
  Future<Either<Failure, File>> pickImageFromCamera({
    CameraDevice preferredCameraDevice = CameraDevice.rear,
    int imageQuality = 80,
  }) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: preferredCameraDevice,
        imageQuality: imageQuality,
      );

      if (pickedFile == null) {
        return const Left(Failure.unexpected(message: 'No image selected'));
      }

      return Right(File(pickedFile.path));
    } catch (e) {
      debugPrint('Error picking image: $e');
      return Left(Failure.unexpected(message: 'Failed to pick image: $e'));
    }
  }

  /// Pick an image from the gallery
  Future<Either<Failure, File>> pickImageFromGallery({
    int imageQuality = 80,
  }) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: imageQuality,
      );

      if (pickedFile == null) {
        return const Left(Failure.unexpected(message: 'No image selected'));
      }

      return Right(File(pickedFile.path));
    } catch (e) {
      debugPrint('Error picking image: $e');
      return Left(Failure.unexpected(message: 'Failed to pick image: $e'));
    }
  }

  /// Upload an image to storage with progress tracking
  Future<Either<Failure, String>> uploadImage({
    required File imageFile,
    required String path,
    String? fileName,
    ProgressCallback? onProgress,
  }) async {
    try {
      final storageRepository = _ref.read(storageRepositoryProvider);
      final String uniqueFileName = fileName ?? const Uuid().v4();

      final result = await storageRepository.uploadImage(
        imageFile: imageFile,
        path: path,
        fileName: uniqueFileName,
        onProgress: onProgress,
      );

      return result;
    } catch (e) {
      debugPrint('Error uploading image: $e');
      return Left(Failure.unexpected(message: 'Failed to upload image: $e'));
    }
  }
}

final imageServiceProvider = Provider<ImageService>((ref) {
  return ImageService(ref);
});
