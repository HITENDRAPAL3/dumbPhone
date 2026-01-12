abstract class UsageRepository {
  Future<bool> hasPermission();
  Future<void> requestPermission();
  Future<Map<String, int>> getDailyUsage();
}
