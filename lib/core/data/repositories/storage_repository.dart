import 'dart:io';
import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sentry_ghana/core/data/models/failure.dart';
import 'package:sentry_ghana/core/data/repositories/storage_repository_interface.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageRepository implements IStorageRepository {
  final SupabaseClient _supabaseClient;

  StorageRepository(this._supabaseClient);

  @override
  Future<Either<Failure, String>> uploadImage({
    required File imageFile,
    required String path,
    required String fileName,
    ProgressCallback? onProgress,
  }) async {
    try {
      // Ensure the path exists
      final String bucketPath = path;
      final String fileExtension = p.extension(imageFile.path);
      final String fullFileName = '$fileName$fileExtension';
      final String fullPath = '$bucketPath/$fullFileName';

      // Create a stream controller to track progress
      final controller = StreamController<double>();

      // Listen to progress updates if callback provided
      if (onProgress != null) {
        controller.stream.listen((progress) {
          onProgress(progress);
        });

        // Start with 0 progress
        controller.add(0);
      }

      // Upload the file with progress tracking
      await _supabaseClient.storage.from('user_uploads').upload(
            fullPath,
            imageFile,
            fileOptions: const FileOptions(
              cacheControl: '3600',
              upsert: true,
            ),
          );

      // Complete with 100% progress
      if (onProgress != null) {
        controller.add(1.0);
        await controller.close();
      }

      // Get the public URL
      final String imageUrl =
          _supabaseClient.storage.from('user_uploads').getPublicUrl(fullPath);

      debugPrint('Image uploaded successfully: $imageUrl');
      return Right(imageUrl);
    } catch (e) {
      debugPrint('Error uploading image: $e');

      if (e is StorageException) {
        if (e.statusCode == '403') {
          return const Left(
              Failure.auth(message: 'Unauthorized: Please log in again'));
        }
      }

      return Left(Failure.unexpected(message: 'Failed to upload image: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFile({
    required String path,
  }) async {
    try {
      await _supabaseClient.storage.from('user_uploads').remove([path]);
      return const Right(null);
    } catch (e) {
      return Left(Failure.unexpected(message: 'Failed to delete file: $e'));
    }
  }
}
