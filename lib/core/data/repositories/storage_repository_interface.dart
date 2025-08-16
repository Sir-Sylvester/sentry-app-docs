import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:sentry_ghana/core/data/models/failure.dart';

typedef ProgressCallback = void Function(double progress);

abstract class IStorageRepository {
  /// Uploads an image file to storage and returns the URL
  /// The [onProgress] callback is called with the upload progress (0.0 to 1.0)
  Future<Either<Failure, String>> uploadImage({
    required File imageFile,
    required String path,
    required String fileName,
    ProgressCallback? onProgress,
  });

  /// Deletes a file from storage
  Future<Either<Failure, void>> deleteFile({
    required String path,
  });
}
