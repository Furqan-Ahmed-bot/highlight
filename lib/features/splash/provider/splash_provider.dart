import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/utils/app_config.dart';
import 'package:highlight/utils/app_enum.dart';

class SplashProvider extends StateNotifier<UserType> {
  SplashProvider() : super(AppConfig.userType);

  void setUserType(UserType type) {
    state = type;
  }
}

final AutoDisposeStateNotifierProvider<SplashProvider, UserType>
    splashProvider =
    AutoDisposeStateNotifierProvider<SplashProvider, UserType>(
        (ref) => SplashProvider());
