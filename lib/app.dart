import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/home/home_screen.dart';
import 'services/audio_service.dart';
import 'services/progress_store.dart';
import 'services/purchases/purchase_store.dart';
import 'services/settings_store.dart';

class AppColors {
  static const background = Color(0xFFFFF8EC);
  static const ink = Color(0xFF3B2F4A);
  static const go = Color(0xFF43A047);
}

class GujaratiMatchApp extends StatelessWidget {
  const GujaratiMatchApp({
    super.key,
    required this.progress,
    required this.settings,
    required this.purchases,
    required this.audio,
  });

  final ProgressStore progress;
  final SettingsStore settings;
  final PurchaseStore purchases;
  final AudioService audio;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ProgressStore>.value(value: progress),
        ChangeNotifierProvider<SettingsStore>.value(value: settings),
        ChangeNotifierProvider<PurchaseStore>.value(value: purchases),
        Provider<AudioService>.value(value: audio),
      ],
      child: MaterialApp(
        title: 'Little Learners: Gujarati Match',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'BalooBhai2',
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF7CC6A4),
            surface: AppColors.background,
          ),
          scaffoldBackgroundColor: AppColors.background,
          splashFactory: InkRipple.splashFactory,
          textTheme: const TextTheme().apply(
            bodyColor: AppColors.ink,
            displayColor: AppColors.ink,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

/// Large, round, toddler-sized icon button.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.color,
    required this.onPressed,
    this.tooltip,
    this.size = 60,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: IconButton.filled(
        onPressed: onPressed,
        tooltip: tooltip,
        style: IconButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
        icon: Icon(icon, size: size * 0.55),
      ),
    );
  }
}
