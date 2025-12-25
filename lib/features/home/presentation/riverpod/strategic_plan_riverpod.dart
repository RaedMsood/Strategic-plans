import 'package:flutter_riverpod/legacy.dart';

import '../../../../core/state/data_state.dart';
import '../../../../core/state/state.dart';
import '../../data/model/comment_model.dart';
import '../../data/model/strategic_plan_model.dart';
import '../../data/repos/strategic_plan_repo.dart';

final getAllStrategicPlanProvider =
    StateNotifierProvider<
      GetAllStrategicPlanNotifier,
      DataState<List<StrategicPlanModel>>
    >((ref) {
      return GetAllStrategicPlanNotifier();
    });

class GetAllStrategicPlanNotifier
    extends StateNotifier<DataState<List<StrategicPlanModel>>> {
  GetAllStrategicPlanNotifier()
    : super(DataState<List<StrategicPlanModel>>.initial([])) {
    getData();
  }

  final _controller = StrategicPlanReposaitory();

  Future<void> getData() async {
    state = state.copyWith(state: States.loading);
    final data = await _controller.getAllStrategicPlan();
    data.fold(
      (failure) {
        state = state.copyWith(state: States.error, exception: failure);
      },
      (data) {
        state = state.copyWith(state: States.loaded, data: data);
      },
    );
  }
}

final getStrategicPlanDetailsProvider =
    StateNotifierProvider.family<
      GetStrategicPlanDetailsNotifier,
      DataState<StrategicPlanModel>,
      int
    >((ref, int planId) {
      return GetStrategicPlanDetailsNotifier(planId);
    });

class GetStrategicPlanDetailsNotifier
    extends StateNotifier<DataState<StrategicPlanModel>> {
  final int planId;

  GetStrategicPlanDetailsNotifier(this.planId)
    : super(DataState<StrategicPlanModel>.initial(StrategicPlanModel.empty())) {
    getData();
  }

  final _controller = StrategicPlanReposaitory();

  Future<void> getData() async {
    state = state.copyWith(state: States.loading);
    final data = await _controller.getStrategicPlanDetails(planId);
    data.fold(
      (failure) {
        state = state.copyWith(state: States.error, exception: failure);
      },
      (data) {
        state = state.copyWith(state: States.loaded, data: data);
      },
    );
  }
}

final getAllCommentsProvider = StateNotifierProvider.autoDispose
    .family<GetAllCommentsNotifier, DataState<List<CommentModel>>, int>((
      ref,
      int planId,
    ) {
      return GetAllCommentsNotifier(planId);
    });

class GetAllCommentsNotifier
    extends StateNotifier<DataState<List<CommentModel>>> {
  final int planId;

  GetAllCommentsNotifier(this.planId)
    : super(DataState<List<CommentModel>>.initial([])) {
    getData();
  }

  final _controller = StrategicPlanReposaitory();

  Future<void> getData() async {
    state = state.copyWith(state: States.loading);
    final data = await _controller.getAllComments(planId);
    data.fold(
      (failure) {
        state = state.copyWith(state: States.error, exception: failure);
      },
      (data) {
        state = state.copyWith(state: States.loaded, data: data);
      },
    );
  }

  void addCommentToList(CommentModel comment) {
    final updatedList = [comment, ...state.data];
    state = state.copyWith(
      state: States.loaded,
      data: updatedList,
    );
  }
}

final addCommentProvider =
    StateNotifierProvider.autoDispose<
      AddCommentNotifier,
      DataState<CommentModel>
    >((ref) => AddCommentNotifier());

class AddCommentNotifier extends StateNotifier<DataState<CommentModel>> {
  AddCommentNotifier()
    : super(DataState<CommentModel>.initial(CommentModel.empty()));
  final _controller = StrategicPlanReposaitory();

  Future<void> addComment({
    required int planId,
    required String comment,
  }) async {
    state = state.copyWith(state: States.loading);
    final user = await _controller.addComment(planId: planId, comment: comment);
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
