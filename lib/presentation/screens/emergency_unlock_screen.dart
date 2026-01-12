import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/bypass_controller.dart';

class EmergencyUnlockScreen extends ConsumerStatefulWidget {
  const EmergencyUnlockScreen({super.key});

  @override
  ConsumerState<EmergencyUnlockScreen> createState() => _EmergencyUnlockScreenState();
}

class _EmergencyUnlockScreenState extends ConsumerState<EmergencyUnlockScreen> {
  Timer? _timer;
  int _holdDurationSeconds = 0;
  bool _isHolding = false;
  
  // Progress 0.0 to 1.0
  double get _progress => _holdDurationSeconds / 10.0; // Hardcoded 10s for MVP

  void _startHolding() {
    setState(() {
      _isHolding = true;
    });
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_holdDurationSeconds >= 100) { // 100 * 100ms = 10 seconds
        _timer?.cancel();
        _onUnlockComplete();
      } else {
        setState(() {
          _holdDurationSeconds++;
        });
      }
    });
  }

  void _stopHolding() {
    _timer?.cancel();
    setState(() {
      _isHolding = false;
      _holdDurationSeconds = 0;
    });
  }

  Future<void> _onUnlockComplete() async {
    final controller = ref.read(bypassControllerProvider.notifier);
    if (controller.canBypass()) {
      await controller.activateBypass();
      if (mounted) {
        context.pop(); // Close unlock screen
        // Optionally nav to home or show success toast
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Emergency Bypass Activated for 15m')),
        );
      }
    } else {
       if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No bypasses remaining today!')),
        );
        _stopHolding();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bypassControllerProvider);
    final remaining = state.settings.maxBypassesPerDay - state.usedBypassesToday;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_clock, size: 64, color: Colors.red),
              const SizedBox(height: 32),
              const Text(
                'EMERGENCY UNLOCK',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '$remaining bypasses remaining today',
                style: const TextStyle(color: Colors.grey),
              ),
              const Spacer(),
              
              if (remaining > 0)
                GestureDetector(
                  onTapDown: (_) => _startHolding(),
                  onTapUp: (_) => _stopHolding(),
                  onTapCancel: _stopHolding,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.red, width: 4),
                      color: _isHolding ? Colors.red.withOpacity(0.2) : Colors.transparent,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (_isHolding)
                            CircularProgressIndicator(
                              value: _progress,
                              color: Colors.white,
                              strokeWidth: 8,
                            ),
                          const SizedBox(height: 16),
                           Text(
                            _isHolding ? 'HOLDING...' : 'HOLD TO\nUNLOCK',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                const Text(
                  'Come back tomorrow.',
                  style: TextStyle(color: Colors.red, fontSize: 24),
                ),
                
              const Spacer(),
              TextButton(
                onPressed: () => context.pop(),
                child: const Text('Cancel', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
