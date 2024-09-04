import 'package:highlight/resources/basic_export.dart';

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
  