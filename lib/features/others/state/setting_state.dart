import 'package:highlight/data/response/api_response.dart';
import 'package:highlight/resources/global.dart';

class SettingState {
  bool loading;
  Map settingsData;

  SettingState({
    this.loading = false,
    this.settingsData = const {},
  });
  SettingState copyWith({bool? loading, Map? settingsData}) {
    return SettingState(
      loading: loading ?? this.loading,
      settingsData: settingsData ?? this.settingsData,
    );
  }
}
