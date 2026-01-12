import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/usage_providers.dart';
import '../controllers/phone_mode_controller.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final hasPerm = await ref.read(usageRepositoryProvider).hasPermission();
    setState(() {
      _hasPermission = hasPerm;
    });
  }

  @override
  Widget build(BuildContext context) {
    final phoneModeState = ref.watch(phoneModeControllerProvider);
    final record = phoneModeState.todayRecord;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Usage Access Permission'),
            subtitle: Text(_hasPermission ? 'Granted' : 'Not Granted'),
            trailing: _hasPermission
                ? const Icon(Icons.check_circle, color: Colors.green)
                : const Icon(Icons.error, color: Colors.red),
            onTap: () async {
              if (!_hasPermission) {
                await ref.read(usageRepositoryProvider).requestPermission();
                await Future.delayed(const Duration(seconds: 1));
                _checkPermission();
              }
            },
          ),
          const Divider(),
           ListTile(
            title: const Text('Manual Refresh'),
            leading: const Icon(Icons.refresh),
            onTap: () async {
               await ref.read(phoneModeControllerProvider.notifier).checkUsage();
            },
          ),
          ListTile(
            title: const Text('Tracked Usage (Today)'),
            subtitle: Text('${record.trackedUsageSeconds} seconds'),
          ),
          ListTile(
            title: const Text('Mode Status'),
            subtitle: Text(phoneModeState.isDumbModeActive ? 'DUMB MODE ACTIVE' : 'Smart Mode'),
            tileColor: phoneModeState.isDumbModeActive ? Colors.red.withOpacity(0.1) : null,
          ),
          const Divider(),
          const Padding(
             padding: EdgeInsets.all(16.0),
             child: Text('Raw App Usage (Top 5):', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ...phoneModeState.currentUsage.entries.take(5).map((e) => ListTile(
            title: Text(e.key),
            trailing: Text('${e.value} s'),
            dense: true,
          )),
          const Divider(),
          const ListTile(
            title: Text('Daily Limit'),
            subtitle: Text('5 minutes (MVP)'),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            title: const Text('Tracked Apps'),
            subtitle: const Text('Select apps to monitor'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              context.push('/app_selection');
            },
          ),
          SwitchListTile(
            title: const Text('Strict Mode'),
            subtitle: const Text('Require PIN to exit or bypass'),
            value: false,
            onChanged: (val) {},
          ),
          const ListTile(
            title: Text('Emergency Contact'),
            subtitle: Text('Not set'),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
