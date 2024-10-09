// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:highlight/resources/basic_export.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserAuth extends LocalStorage {
  static String token = '';

  final Map<String, dynamic> map;
  UserAuth({this.map = const {}}) : super(fileName: "user_auth", value: map);

  @override
  Future<void> clear() async {
    await clearLocal();
    token = '';
  }

  String get accessToken => map['token'] as String? ?? '';

  @override
  Future<void> init() async {
    token = UserAuth(map: await readFromFile()).accessToken;
  }
}

saveUserToken(token) async {
  authToken = token;
  SharedPreferences spPref = await SharedPreferences.getInstance();

  spPref.setString("authtoken", token);

  G.Log('User Token Saved ${authToken}');
}
