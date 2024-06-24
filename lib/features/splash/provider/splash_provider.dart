import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/resources/app_config.dart';
import 'package:highlight/resources/app_enum.dart';

class SplashProvider extends StateNotifier<UserType> {
  SplashProvider() : super(AppConfig.userType);

  void setUserType(UserType type) {
    AppConfig.userType = type;
  }
}

final AutoDisposeStateNotifierProvider<SplashProvider, UserType>
    splashProvider = AutoDisposeStateNotifierProvider<SplashProvider, UserType>(
        (ref) => SplashProvider());
