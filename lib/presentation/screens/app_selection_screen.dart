import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/tracked_app_config.dart';

class AppSelectionScreen extends ConsumerWidget {
  const AppSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trackedAppsBox = Hive.box<TrackedAppConfig>('tracked_apps');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Apps to Track'),
      ),
      body: ValueListenableBuilder(
        valueListenable: trackedAppsBox.listenable(),
        builder: (context, Box<TrackedAppConfig> box, _) {
          final apps = box.values.toList();
          
          if (apps.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.apps, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'No apps configured yet',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Default tracked apps will be added automatically',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            itemCount: apps.length,
            itemBuilder: (context, index) {
              final app = apps[index];
              return SwitchListTile(
                title: Text(app.appName),
                subtitle: Text(app.packageName),
                secondary: _getIconForCategory(app.category),
                value: app.isTracked,
                onChanged: (value) {
                  final updatedApp = TrackedAppConfig(
                    packageName: app.packageName,
                    appName: app.appName,
                    isTracked: value,
                    category: app.category,
                  );
                  box.put(app.packageName, updatedApp);
                },
              );
            },
          );
        },
      ),
    );
  }

  Icon _getIconForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'social':
        return const Icon(Icons.people, color: Colors.blue);
      case 'entertainment':
        return const Icon(Icons.movie, color: Colors.purple);
      case 'games':
        return const Icon(Icons.sports_esports, color: Colors.orange);
      default:
        return const Icon(Icons.apps, color: Colors.grey);
    }
  }
}
