import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/main_layout.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set browser tab title for web
  SystemChrome.setApplicationSwitcherDescription(
    const ApplicationSwitcherDescription(
      label: 'NexaCorp EMS',
      primaryColor: 0xFF2C3E50,
    ),
  );

  runApp(const EMSApp());
}

class EMSApp extends StatelessWidget {
  const EMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NexaCorp — Employee Management System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Smooth scroll physics on web
      scrollBehavior: const _WebScrollBehavior(),
      home: const MainLayout(),
    );
  }
}

/// Enables drag-scroll on web desktop (for mouse and touch)
class _WebScrollBehavior extends MaterialScrollBehavior {
  const _WebScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}
