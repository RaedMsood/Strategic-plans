import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../core/state/state.dart';
import '../../../../core/state/data_state.dart';
import '../../data/model/auth_model.dart';
import '../../data/repos/user_repo.dart';

final userProvider =
    StateNotifierProvider.autoDispose<UserNotifier, DataState<AuthModel>>(
      (ref) => UserNotifier(),
    );

class UserNotifier extends StateNotifier<DataState<AuthModel>> {
  UserNotifier() : super(DataState<AuthModel>.initial(AuthModel.empty()));
  final _controller = UserReposaitory();

  Future<void> logIn({
    required String login,
    required String password,
    required String deviceToken,
  }) async {
    state = state.copyWith(state: States.loading);
    final user = await _controller.logIn(
      login: login,
      password: password,
      deviceToken: deviceToken,
    );
    user.fold(
      (f) {
        state = state.copyWith(state: States.error, exception: f);
      },
      (data) {
        state = state.copyWith(state: States.loaded, data: data);
      },
    );
  }
}

final logoutProvider =
StateNotifierProvider.autoDispose<LogoutController, DataState<Unit>>(
      (ref) {
    return LogoutController();
  },
);

class LogoutController extends StateNotifier<DataState<Unit>> {
  LogoutController() : super(DataState<Unit>.initial(unit));
  final _controller = UserReposaitory();

  Future<void> logout() async {
    state = state.copyWith(state: States.loading);

    final data = await _controller.logout();
    data.fold((f) {
      state = state.copyWith(state: States.error, exception: f);
    }, (data) {
      state = state.copyWith(state: States.loaded);
    });
  }
}

