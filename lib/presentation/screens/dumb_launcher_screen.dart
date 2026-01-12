import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class DumbLauncherScreen extends ConsumerStatefulWidget {
  const DumbLauncherScreen({super.key});

  @override
  ConsumerState<DumbLauncherScreen> createState() => _DumbLauncherScreenState();
}

class _DumbLauncherScreenState extends ConsumerState<DumbLauncherScreen> {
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
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {},
      child: Scaffold(
        // Background color is handled by DumbTheme
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _currentTime,
                        style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
                      ),
                      Text(
                        DateFormat('EEEE, MMM d').format(DateTime.now()),
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                const Text(
                  'DUMB MODE',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Limited functionality active',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 48),
                _buildMenuItem(context, 'Phone', Icons.phone),
                _buildMenuItem(context, 'Maps', Icons.map),
                _buildMenuItem(context, 'Tools', Icons.grid_view),
                _buildMenuItem(context, 'Camera', Icons.camera_alt),
                const Divider(color: Colors.white, height: 48),
                _buildMenuItem(context, 'Settings', Icons.settings, onTap: () => context.push('/settings')),
                const Spacer(),
                Center(
                  child: OutlinedButton(
                    onPressed: () {
                      context.push('/emergency_unlock');
                    },
                    child: const Text('Emergency Unlock'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: InkWell(
        onTap: onTap ?? () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title would open here')),
          );
        },
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
