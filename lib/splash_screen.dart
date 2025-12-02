import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      duration: 2000,
      splash: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0.2, end: 1.0),
        duration: const Duration(seconds: 3),
        curve: Curves.easeOutBack,
        builder: (_, value, __) {
          // make sure value is always between 0 and 1
          final safeValue = value.clamp(0.0, 1.0);

          return Opacity(
            opacity: safeValue,
            child: Transform.scale(
              scale: safeValue,
              child: const Text(
                "ToDo App",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          );
        },
      ),
      nextScreen: const HomeScreen(),
      splashTransition: SplashTransition.fadeTransition,
      backgroundColor: Colors.white,
      curve: Curves.fastEaseInToSlowEaseOut,
    );
  }
}
