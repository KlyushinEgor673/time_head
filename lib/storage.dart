import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Storage {
  static final flutterSecureStorage = FlutterSecureStorage();
  static Future<void> write(String key, String value) async{
    await flutterSecureStorage.write(key: key, value: value);
  }

  static Future<String?> read(String key) async{
    final value = await flutterSecureStorage.read(key: key);
    return value;
  }

  static Future<void> delete(String key) async{
    await flutterSecureStorage.delete(key: key);
  }
}