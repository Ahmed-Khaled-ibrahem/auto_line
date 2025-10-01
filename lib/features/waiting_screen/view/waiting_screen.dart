import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import '../../../app/helpers/assets_helper.dart';
import '../../../app/theme/app_theme.dart';
import 'animation.dart';

class WaitingScreen extends ConsumerStatefulWidget {
  const WaitingScreen({super.key});

  @override
  ConsumerState createState() => _WaitingScreenState();
}

class _WaitingScreenState extends ConsumerState<WaitingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 0.3.sh,
                  child: Image.asset(AssetsHelper.logoFullColored),
                ),
                SizedBox(height: 0.4.sh, child: AnimationCar()),
                Text(
                  'Busy...',
                  style: TextStyle(
                    fontSize: 0.06.sh,
                    fontWeight: FontWeight.bold,
                    color: AppColors.lightBlackColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
