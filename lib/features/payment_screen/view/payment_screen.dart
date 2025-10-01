import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../app/helpers/assets_helper.dart';
import '../../../app/theme/app_theme.dart';

// This is the PaymentScreen widget
// It is a stateful widget that handles its own state
class PaymentScreen extends ConsumerStatefulWidget {
  // The constructor for the PaymentScreen widget
  const PaymentScreen({super.key});

  // The createState method returns an instance of the _PaymentScreenState class
  @override
  ConsumerState createState() => _PaymentScreenState();
}

// This is the private class that handles the state
// of the PaymentScreen widget
class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  // The build method returns a Scaffold widget that contains
  // a SafeArea widget and a SingleChildScrollView widget
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // This is a Row widget that contains a GestureDetector
              // and an Expanded widget
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // This is a GestureDetector widget that calls the context.go
                  // method when tapped
                  GestureDetector(
                    onTap: () {
                      context.go('/');
                    },
                    child: SizedBox(
                      height: 0.15.sh,
                      child: Image.asset(AssetsHelper.logoFullColored),
                    ),
                  ),
                  // This is an Expanded widget that contains an Align widget
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            // This is a Text widget that displays a message
                            // in Arabic
                            Text(
                              'الرجاء اختيار طريقة الدفع',
                              style: TextStyle(fontSize: 0.04.sh),
                              overflow: TextOverflow.ellipsis,
                            ),
                            // This is a Text widget that displays a message
                            // in English
                            Text(
                              'Please choose payment method',
                              style: TextStyle(fontSize: 0.04.sh),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // This is a SizedBox widget that contains a Center widget
              // which contains a Row widget
              SizedBox(
                height: 0.7.sh,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // This is a function call to buildPaymentButton
                      // that returns an Expanded widget
                      buildPaymentButton('Cash كاش', () {
                        context.go('/');
                      }),
                      // This is another function call to buildPaymentButton
                      // that returns an Expanded widget
                      buildPaymentButton('Card شبكة', () {
                        context.go('/');
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // This is a private function that returns a Widget
  // It is called buildPaymentButton and takes two parameters: text and onTap
  Widget buildPaymentButton(String text, onTap) {
    // This is an Expanded widget that contains a Padding widget
    // which contains an ElevatedButton widget
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.r),
            child: Text(text, style: TextStyle(fontSize: 0.04.sh, color: Colors.white)),
          ),
        ),
      ),
    );
  }
}