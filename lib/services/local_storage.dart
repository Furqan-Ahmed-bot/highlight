import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart' as pp;
import 'package:highlight/resources/basic_export.dart';

abstract class LocalStorage<T> {
  final String fileName;
  final T value;

  const LocalStorage({
    required this.fileName,
    required this.value,
  });

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  Future<void> save() async {
    await _storage.write(key: fileName, value: jsonEncode(value));
  }

  Future<T> readFromFile() async {
    String? content;
    try {
      content = await _storage.read(key: fileName);
    } catch (e) {
      G.Log(e);
    }
    return content != null ? jsonDecode(content) as T : value;
  }

  Future<void> clearLocal() async {
    await _storage.delete(key: fileName);
  }

  Future<void> clear();
  Future<void> init();

  static Future<void> deletePreviousStorage() async {
    File file = File(
        join((await pp.getApplicationSupportDirectory()).path, 'first_launch'));
    if (!file.existsSync()) {
      await const FlutterSecureStorage().deleteAll();
      file.createSync();
    }
  }
}
