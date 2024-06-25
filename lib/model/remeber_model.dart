import 'package:highlight/resources/basic_export.dart';

class RememberMe extends LocalStorage {
  static String? email;

  final Map<String, dynamic> map;
  RememberMe({this.map = const {}})
      : super(fileName: "remember_me", value: map);

  @override
  Future<void> clear() async {
    await clearLocal();
    email = null;
  }

  String? get _email => map['email'] as String?;

  @override
  Future<void> init() async {
    email = RememberMe(map: await readFromFile())._email;
  }
}
