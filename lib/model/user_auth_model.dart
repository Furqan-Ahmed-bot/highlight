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

class AuthPreferences {
  static const String _authTokenKey = 'authToken';
  static const String _userRoleKey = 'userRole';
  static const String _isProfileCompleteKey = 'isProfileComplete';
  static Future<void> saveAuthTokenAndRole(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_authTokenKey, token);
  }

  static Future<String?> getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_authTokenKey);
  }

  static Future<void> clearAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_authTokenKey);
    await prefs.remove(_userRoleKey);
    await prefs.remove(_isProfileCompleteKey);
  }
}
