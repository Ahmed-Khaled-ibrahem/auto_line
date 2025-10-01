import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'helper.dart';

final serialProvider = Provider<SerialHelper>((ref) {
  final helper = SerialHelper();
  ref.onDispose(() => helper.dispose());
  helper.init();
  return helper;
});


final liveStatusProvider = StateProvider<bool>((ref) => false);