import 'package:flutter_riverpod/flutter_riverpod.dart';

// Define the StateNotifier that manages the notification count
class NotificationCountNotifier extends StateNotifier<int> {
  NotificationCountNotifier() : super(0); // Initial count is 0

  void increment() {
    state++;
  }

  void reset() {
    state = 0;
  }
}

// Create the StateNotifierProvider to provide access to the notifier
final notificationCountProvider = StateNotifierProvider<NotificationCountNotifier, int>((ref) {
  return NotificationCountNotifier();
});