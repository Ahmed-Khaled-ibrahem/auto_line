import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// Import all the screens
import '../../features/payment_screen/view/payment_screen.dart';
import '../../features/program_selection/view/program_selection_screen.dart';
import '../../features/start_screen/view/start_screen.dart';
import '../../features/waiting_screen/view/waiting_screen.dart';
import '../wrapper/app_wrapper.dart';

// Provider for the root navigator
final _rootNavigatorKeyProvider = Provider<GlobalKey<NavigatorState>>(
  (ref) => GlobalKey<NavigatorState>(),
);

// Provider for the app router
final appRouterProvider = Provider<GoRouter>((ref) {
  // Get the root navigator key from the provider
  final GlobalKey<NavigatorState> rootKey = ref.watch(
    _rootNavigatorKeyProvider,
  );

  // Create the router with the routes
  return GoRouter(
    // The shell route wraps all the routes with the AppWrapper
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AppWrapper(child: child);
        },
        routes: [
          // The routes for each screen
          GoRoute(path: '/', builder: (context, state) => const StartScreen()),
          GoRoute(
            path: '/program-selection',
            builder: (context, state) => const ProgramSelectionScreen(),
          ),
          GoRoute(
            path: '/payment',
            builder: (context, state) => const PaymentScreen(),
          ),
          GoRoute(
            path: '/busy',
            builder: (context, state) => const WaitingScreen(),
          ),
        ],
      ),
    ],
  );
});
