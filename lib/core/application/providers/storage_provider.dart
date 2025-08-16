import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_ghana/core/application/providers/auth_provider.dart';
import 'package:sentry_ghana/core/data/repositories/storage_repository.dart';
import 'package:sentry_ghana/core/data/repositories/storage_repository_interface.dart';

final storageRepositoryProvider = Provider<IStorageRepository>((ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return StorageRepository(supabaseClient);
});
