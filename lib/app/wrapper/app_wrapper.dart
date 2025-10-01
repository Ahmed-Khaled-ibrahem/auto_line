import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/serial_communication/provider.dart';
import '../routes/app_router.dart';

class AppWrapper extends ConsumerStatefulWidget {
  const AppWrapper({super.key, required this.child});
  final Widget child;
  @override
  AppWrapperState createState() => AppWrapperState();
}

class AppWrapperState extends ConsumerState<AppWrapper> {
  @override
  void initState() {
    super.initState();

    // Listen to the serial messages stream once provider is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final serial = ref.read(serialProvider);
      serial.messages.listen((line) {
        if (line.startsWith('live:')) {
          final value = line.substring(5);
          bool isLive = value[0] == '1';
          ref.read(liveStatusProvider.notifier).state = isLive;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {

    ref.listen<bool>(liveStatusProvider, (previous, next) {
      if (previous != next) {
        if (next) {
          context.go('/busy');   // Only when status changes to busy
        } else {
          context.go('/');   // Back when free again
        }
      }
    });

    return Builder(
      builder: (context) {
        final router = ref.read(appRouterProvider);
        return widget.child;
      },
    );
  }
}
