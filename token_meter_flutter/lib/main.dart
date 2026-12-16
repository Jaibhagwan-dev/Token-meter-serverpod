// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/dashboard_screen.dart';
import 'theme/token_meter_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const TokenMeterApp());
}

/// Root Flutter application for Token Meter.
class TokenMeterApp extends StatelessWidget {
  const TokenMeterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Token Meter — AI Usage Intelligence',
      debugShowCheckedModeBanner: false,
      theme: TokenMeterTheme.buildTheme(),
      home: const DashboardScreen(),
    );
  }
}
