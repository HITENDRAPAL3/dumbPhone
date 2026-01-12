import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/usage_native_source.dart';
import '../../data/repositories/usage_repository_impl.dart';
import '../../domain/repositories/usage_repository.dart';

final usageNativeSourceProvider = Provider<UsageNativeSource>((ref) {
  return UsageNativeSource();
});

final usageRepositoryProvider = Provider<UsageRepository>((ref) {
  final nativeSource = ref.watch(usageNativeSourceProvider);
  return UsageRepositoryImpl(nativeSource);
});
