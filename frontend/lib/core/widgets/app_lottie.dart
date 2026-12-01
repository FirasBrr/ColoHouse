import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Lottie animation from assets/lottie/<name>.json.
/// If the file is missing or invalid, [fallback] is shown instead (the screen never breaks).
class AppLottie extends StatelessWidget {
  final String name;
  final double size;
  final bool repeat;
  final Widget fallback;

  const AppLottie(
    this.name, {
    super.key,
    required this.size,
    required this.fallback,
    this.repeat = true,
  });

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      'assets/lottie/$name.json',
      width: size,
      height: size,
      repeat: repeat,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}
