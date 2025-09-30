import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieAnimationWidget extends StatelessWidget {
  final String animationPath;
  final double? width;
  final double? height;
  final bool repeat;
  final bool reverse;

  const LottieAnimationWidget({
    super.key,
    required this.animationPath,
    this.width,
    this.height,
    this.repeat = true,
    this.reverse = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Lottie.asset(
        animationPath,
        repeat: repeat,
        reverse: reverse,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.celebration,
            size: 48,
            color: Colors.orange,
          );
        },
      ),
    );
  }
}

// Специальные виджеты для разных типов празднований
class CelebrationAnimation extends StatelessWidget {
  final double? size;

  const CelebrationAnimation({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return LottieAnimationWidget(
      animationPath: 'assets/animations/celebration.json',
      width: size ?? 100,
      height: size ?? 100,
    );
  }
}

class BirthdayAnimation extends StatelessWidget {
  final double? size;

  const BirthdayAnimation({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return LottieAnimationWidget(
      animationPath: 'assets/animations/birthday.json',
      width: size ?? 100,
      height: size ?? 100,
    );
  }
}

class AchievementAnimation extends StatelessWidget {
  final double? size;

  const AchievementAnimation({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return LottieAnimationWidget(
      animationPath: 'assets/animations/achievement.json',
      width: size ?? 100,
      height: size ?? 100,
    );
  }
}

class HolidayAnimation extends StatelessWidget {
  final double? size;

  const HolidayAnimation({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return LottieAnimationWidget(
      animationPath: 'assets/animations/holiday.json',
      width: size ?? 100,
      height: size ?? 100,
    );
  }
}


