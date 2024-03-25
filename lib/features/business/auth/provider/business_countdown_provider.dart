import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessCountNotifierProvider extends StateNotifier<CountDownController> {
  BusinessCountNotifierProvider() : super(CountDownController());

  void restartTimer() {
    state.restart();
  }

  void stopTimer() {
    if (!state.isPaused) {
      state.pause();
    }
  }

  void resumeTimer() {
    if (state.isPaused) {
      state.resume();
    }
  }
}

final AutoDisposeStateNotifierProvider<BusinessCountNotifierProvider,
        CountDownController> businessCounterProvider =
    AutoDisposeStateNotifierProvider<BusinessCountNotifierProvider,
        CountDownController>((ref) => BusinessCountNotifierProvider());
