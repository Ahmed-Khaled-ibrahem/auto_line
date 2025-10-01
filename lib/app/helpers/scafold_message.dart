import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

// Global key for scaffold messenger state to show snackbar and toast
final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

// Service class to show snackbar and toast
class SnackbarService {
  // Method to show snackbar
  void showMessage(String message, {Color? backgroundColor}) {
    // Get current state of scaffold messenger
    final messenger = rootScaffoldMessengerKey.currentState;
    // Hide current snackbar
    messenger?.hideCurrentSnackBar();
    // Show new snackbar
    messenger?.showSnackBar(
      SnackBar(
        content: Text(message),
        // Message content
        duration: const Duration(seconds: 2),
        // Duration of snackbar
        backgroundColor: backgroundColor,
        // Background color of snackbar
        behavior: SnackBarBehavior.floating,
        // Behavior of snackbar
        shape: RoundedRectangleBorder(
          // Shape of snackbar
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }

  // Method to show toast
  void showToast(String message) {
    // Show toast with specified properties
    toastification.show(
      type: ToastificationType.success,
      // Type of toast
      style: ToastificationStyle.fillColored,
      // Style of toast
      autoCloseDuration: const Duration(seconds: 3),
      // Auto close duration of toast
      title: Text(message),
      // Title of toast
      alignment: Alignment.topCenter,
      // Alignment of toast
      direction: TextDirection.ltr,
      // Direction of toast
      animationDuration: const Duration(milliseconds: 300),
      // Animation duration of toast
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          // Animation builder of toast
          opacity: animation,
          child: child,
        );
      },
      icon: const Icon(Icons.check),
      // Icon of toast
      showIcon: true,
      // Show or hide icon of toast
      primaryColor: Colors.green,
      // Primary color of toast
      // backgroundColor: Colors.white, // Background color of toast
      // foregroundColor: Colors.black, // Foreground color of toast
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      // Padding of toast
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      // Margin of toast
      borderRadius: BorderRadius.circular(12),
      // Border radius of toast
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        ),
      ],
      // Box shadow of toast
      // showProgressBar: true, // Show or hide progress bar of toast
      // closeButton: ToastCloseButton( // Close button of toast
      //   showType: CloseButtonShowType.onHover, // Show type of close button
      //   buttonBuilder: (context, onClose) {
      //     return OutlinedButton.icon( // Builder of close button
      //       onPressed: onClose,
      //       icon: const Icon(Icons.close, size: 20),
      //       label: const Text('Close'),
      //     );
      //   },
      // ),
      closeOnClick: true,
      // Close on click of toast
      pauseOnHover: true,
      // Pause on hover of toast
      dragToClose: true,
      // Drag to close of toast
      applyBlurEffect: true, // Apply blur effect of toast
    );
  }
}
