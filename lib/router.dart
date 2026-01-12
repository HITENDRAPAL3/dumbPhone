import 'package:go_router/go_router.dart';

import 'presentation/screens/smart_launcher_screen.dart';
import 'presentation/screens/dumb_launcher_screen.dart';
import 'presentation/screens/settings_screen.dart';
import 'presentation/screens/emergency_unlock_screen.dart';
import 'presentation/screens/app_selection_screen.dart';

final router = GoRouter(
  initialLocation: '/smart_home',
  routes: [
    GoRoute(
      path: '/smart_home',
      builder: (context, state) => const SmartLauncherScreen(),
    ),
    GoRoute(
      path: '/dumb_home',
      builder: (context, state) => const DumbLauncherScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/emergency_unlock',
      builder: (context, state) => const EmergencyUnlockScreen(),
    ),
    GoRoute(
      path: '/app_selection',
      builder: (context, state) => const AppSelectionScreen(),
    ),
  ],
);
