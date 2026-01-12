import '../../domain/repositories/usage_repository.dart';
import '../datasources/usage_native_source.dart';

class UsageRepositoryImpl implements UsageRepository {
  final UsageNativeSource _nativeSource;

  UsageRepositoryImpl(this._nativeSource);

  @override
  Future<bool> hasPermission() {
    return _nativeSource.hasPermission();
  }

  @override
  Future<void> requestPermission() {
    return _nativeSource.requestPermission();
  }

  @override
  Future<Map<String, int>> getDailyUsage() {
    return _nativeSource.getDailyUsage();
  }
}
