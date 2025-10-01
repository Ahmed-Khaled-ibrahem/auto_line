import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class AnimationCar extends StatefulWidget {
  const AnimationCar({super.key});
  @override
  State<AnimationCar> createState() => _AnimationState();
}

class _AnimationState extends State<AnimationCar> {
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 2,
      child: Lottie.asset(
        'assets/lottie/car_wash.json',
        errorBuilder: (context, error, stackTrace) {
          return Text(error.toString());
        },
        fit: BoxFit.fitWidth,
      ),
    );
  }
}
