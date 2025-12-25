import 'package:dartz/dartz.dart';

import '../../../../core/network/remote_request.dart';
import '../../../../core/network/urls.dart';
import '../model/auth_model.dart';

class UserRemoteDataSource {
  UserRemoteDataSource();

  Future<AuthModel> logIn({
    required String login,
    required String password,
    required String deviceToken,
  }) async {
    final response = await RemoteRequest.postData(
      path: AppURL.logIn,
      data: {"login": login, "password": password, 'device_token': deviceToken},
    );
    return AuthModel.fromJson(response.data['data']);
  }

  Future<Unit> logout() async {
    await RemoteRequest.postData(path: AppURL.logout);
    return Future.value(unit);
  }
}
