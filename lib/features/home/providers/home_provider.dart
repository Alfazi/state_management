import 'package:flutter_riverpod/flutter_riverpod.dart';

// Notifier for home counter
class HomeNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void increment() {
    state++;
  }

  void decrement() {
    state--;
  }
}

// Provider for home counter
final homeProvider = NotifierProvider<HomeNotifier, int>(HomeNotifier.new);
