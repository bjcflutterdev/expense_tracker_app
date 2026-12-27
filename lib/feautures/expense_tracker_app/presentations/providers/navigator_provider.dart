import 'package:flutter_riverpod/flutter_riverpod.dart';

class NavigatorNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void currentIndex(int index) {
    state = index;
  }
}

final navigatorProvider = NotifierProvider<NavigatorNotifier, int>(
  NavigatorNotifier.new,
);
