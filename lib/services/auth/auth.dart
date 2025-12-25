import 'dart:convert';
import 'dart:developer';
import 'package:flutter/cupertino.dart';

import '../../core/local/secure_storage.dart';
import '../../features/user/data/model/auth_model.dart';
import '../../injection.dart';

class Auth {
  factory Auth() {
    _instance ??= Auth._();

    return _instance!;
  }

  final String _key = 'user';
  final WingsSecureStorage secureStorage = sl<WingsSecureStorage>();

  Auth._() {
    onInit();
  }

  Future<void> onInit() async {
    try {
      var read = await secureStorage.read(key: _key);

      if (read != null) {
        Map<String, dynamic> map = jsonDecode(read);
        AuthModel authModel = AuthModel.fromJson(map);
        user = authModel;
      }
      debugPrint("token: ${user.token}");
    } catch (ex) {
      throw '$ex';
    }
  }

  static Auth? _instance;

  AuthModel user = AuthModel.empty();

  bool get loggedIn => user.token.isNotEmpty;

  String get token => user.token;

  String get name => user.user.name;

  String get nationalId => user.user.nationalId;

  String get email => user.user.email;

  String get type => user.user.type;

  int get userType => user.user.roleId;

  Future<void> login(AuthModel data) async {
    user = data;
    _writeToCache();
  }

  _writeToCache() {
    final cacheMap = user.toJsonForCache();
    log(jsonEncode(cacheMap), name: 'user');
    secureStorage.write(key: _key, value: jsonEncode(cacheMap));
  }

  Future logout() async {
    await secureStorage.delete(key: 'fcmToken');
    user = AuthModel.empty();
    await secureStorage.delete(key: _key);
  }

  Future<void> setFcmToken(String fcmToken) async {
    await secureStorage.write(key: "fcm_token", value: fcmToken);
  }

  Future<String> getFcmToken() async {
    final fcmToken = await secureStorage.read(key: "fcm_token");
    return fcmToken ?? "";
  }
}
