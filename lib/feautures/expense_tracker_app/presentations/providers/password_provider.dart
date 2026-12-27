import 'package:flutter_riverpod/flutter_riverpod.dart';

class PasswordNotifier extends Notifier<bool> {
  @override
  bool build() {
    return true;
  }

  void togglePassword() {
    state = !state;
  }
}

final passwordProvider = NotifierProvider<PasswordNotifier, bool>(
  PasswordNotifier.new,
);
