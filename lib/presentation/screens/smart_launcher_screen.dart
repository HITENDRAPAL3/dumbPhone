import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/theme_provider.dart';

class SmartLauncherScreen extends ConsumerStatefulWidget {
  const SmartLauncherScreen({super.key});

  @override
  ConsumerState<SmartLauncherScreen> createState() => _SmartLauncherScreenState();
}

class _SmartLauncherScreenState extends ConsumerState<SmartLauncherScreen> {
  String _currentTime = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTime());
  }

  void _updateTime() {
    setState(() {
      _currentTime = DateFormat('HH:mm').format(DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevent back button from exiting app
      onPopInvokedWithResult: (didPop, result) {
        // Optional: Show toast or do nothing
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Clock Display
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    _currentTime,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    DateFormat('EEEE, MMM d').format(DateTime.now()),
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                
                // App Grid
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 4,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 24,
                    children: [
                      _buildAppIcon(context, 'Phone', Icons.phone, Colors.green),
                      _buildAppIcon(context, 'Messages', Icons.message, Colors.blue),
                      _buildAppIcon(context, 'Camera', Icons.camera_alt, Colors.purple),
                      _buildAppIcon(context, 'Maps', Icons.map, Colors.red),
                      _buildAppIcon(context, 'Settings', Icons.settings, Colors.grey, onTap: () {
                        context.push('/settings');
                      }),
                    ],
                  ),
                ),
                
                // Debug Button
                OutlinedButton.icon(
                  onPressed: () {
                    ref.read(themeControllerProvider.notifier).setDumbMode();
                    context.go('/dumb_home');
                  },
                  icon: const Icon(Icons.bug_report),
                  label: const Text('Test: Switch to Dumb Mode'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppIcon(BuildContext context, String label, IconData icon, Color color, {VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$label app would open here')),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
