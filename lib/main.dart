import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:sentient_space_shooter/home_screen.dart';
import 'package:sentient_space_shooter/my_game.dart';
import 'package:sentient_space_shooter/overlays/game_over_overlay.dart';

import 'components/splash_screen.dart';
import 'overlays/title_overlay.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: false, // set false for release
      builder: (context) => const MaterialApp(
        useInheritedMediaQuery: true,
        debugShowCheckedModeBanner: false,
        home: SplashScreen(), // Start with splash
      ),
    ),
  );
}

