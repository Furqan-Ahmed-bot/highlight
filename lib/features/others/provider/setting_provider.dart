// ignore_for_file: avoid_print

// import 'package:firebase_storage/firebase_storage.dart';
import 'package:highlight/features/business/business_wallet/view/payment_intent.dart';
import 'package:highlight/features/others/state/setting_state.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../repository/addfunds/add_funds_repository.dart';
import '../../../repository/chats/chats_repository.dart';
import '../../../repository/notifications/notification_repository.dart';
import '../../../repository/setting/setting_repo.dart';
import '../state/notifications_state.dart';

class SettingProvider extends StateNotifier<SettingState> {
  final SettingRepository repo;

  SettingProvider({
    required this.repo,
  }) : super(SettingState());

  Future<dynamic> getDocumentation(endpoint) async {
    state = state.copyWith(loading: true);
    await repo.getPrivacyPolicy(endpoint).then((res) {
      G.Log(res);

      // Navigator.pop(context);
      final data = res["data"];

      state = state.copyWith(
        settingsData: data,
        loading: false,
      );

      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<dynamic> deleteAccount(context) async {
    await repo.deleteAccount().then((res) async {
      Navigator.pushNamedAndRemoveUntil(context, RouteName.selectUser, (route) => false);

      SharedPreferences preferences = await SharedPreferences.getInstance();
      preferences.remove('authtoken');

      await UserAuth().clear();

      if (AppConfig.userType == UserType.business) {
        // ref.read(businessProfileProvider.notifier).clearState();
      } else {
        // ref.read(athleteCreateProfileProvider.notifier).clearState();
      }
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }
}

final StateNotifierProvider<SettingProvider, SettingState> settingProvider = StateNotifierProvider<SettingProvider, SettingState>(
  (ref) => SettingProvider(
    repo: SettingRepository(),
  ),
);
