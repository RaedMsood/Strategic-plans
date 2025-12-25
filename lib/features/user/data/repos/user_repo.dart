import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../data_source/user_remote_data_source.dart';
import '../model/auth_model.dart';

class UserReposaitory {
  final UserRemoteDataSource _userRemoteDataSource = UserRemoteDataSource();

  Future<Either<DioException, AuthModel>> logIn({
    required String login,
    required String password,
    required String deviceToken,
  }) async {
    try {
      final remote = await _userRemoteDataSource.logIn(
        login: login,
        password: password,
        deviceToken: deviceToken,
      );
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }

  Future<Either<DioException, Unit>> logout() async {
    try {
      final remote = await _userRemoteDataSource.logout();
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }
}
