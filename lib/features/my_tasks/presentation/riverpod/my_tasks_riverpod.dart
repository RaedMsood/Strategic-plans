import 'dart:ui';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/state/data_state.dart';
import '../../../../core/state/state.dart';
import '../../data/model/my_tasks_data.dart';
import '../../data/model/status_model.dart';
import '../../data/repos/my_tasks_reposaitory.dart';

final getTasksProvider =
    StateNotifierProvider.family<
      GetTasksNotifier,
      DataState<List<MyTasksData>>,
      int
    >((ref, bookingType) {
      return GetTasksNotifier(bookingType);
    });

class GetTasksNotifier extends StateNotifier<DataState<List<MyTasksData>>> {
  GetTasksNotifier(this.taskType)
    : super(DataState<List<MyTasksData>>.initial([])) {
    getData();
  }

  int taskType;

  final _controller = MyTasksReposaitory();

  Future<void> getData() async {
    state = state.copyWith(state: States.loading);
    final data = await _controller.getTasksTypeFilter(filterType: taskType);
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

final statusColorsProvider = Provider.family<StatusColors, String>((
  ref,
  status,
) {
  switch (status) {
    case 'قيد الانتظار':
      return const StatusColors(
        background: Color(0xffFFF3CD),
        text: Color(0xffFFA500),
      );
    case 'قيد التنفيذ':
      return const StatusColors(
        background: Color(0xFFE3F0FF),
        text: Color(0xff005ef5),
      );
    case 'مكتملة':
      return const StatusColors(
        background: Color(0xffD4EDDA),
        text: Color(0xff28A745),
      );
    default:
      return const StatusColors(
        background: Color(0xffFFE2E2),
        text: Color(0xffFF4D4F),
      );
  }
});

final myTaskDetailsProvider = StateNotifierProvider.autoDispose
    .family<MyTaskDetailsController, DataState<MyTasksData>, int>((
      ref,
      int id,
    ) {
      return MyTaskDetailsController(id);
    });

class MyTaskDetailsController
    extends StateNotifier<DataState<MyTasksData>> {
  final int id;

  MyTaskDetailsController(this.id)
    : super(DataState<MyTasksData>.initial(MyTasksData.empty())) {
    getData();
  }

  final _controller = MyTasksReposaitory();

  Future<void> getData() async {
    state = state.copyWith(state: States.loading);
    final data = await _controller.myTaskDetails(id: id);
    data.fold(
      (failure) {
        state = state.copyWith(state: States.error, exception: failure);
      },
      (orderDetailsData) {
        state = state.copyWith(state: States.loaded, data: orderDetailsData);
      },
    );
  }
}

final updateTaskCompletionProvider =
    StateNotifierProvider.autoDispose<UpdateTaskCompletionNotifier, DataState<Unit>>((
      ref,
    ) {
      return UpdateTaskCompletionNotifier();
    });

class UpdateTaskCompletionNotifier extends StateNotifier<DataState<Unit>> {
  UpdateTaskCompletionNotifier() : super(DataState<Unit>.initial(unit));
  final _controller = MyTasksReposaitory();

  updateTaskCompletion({
    required int taskId,
    required int statusId,
    required double completionRate,
  }) async {
    state = state.copyWith(state: States.loading);
    final rates = await _controller.updateTaskCompletion(
      taskId: taskId,
      statusId: statusId,
      completionRate: completionRate,
    );
    rates.fold(
      (failure) {
        state = state.copyWith(state: States.error, exception: failure);
      },
      (data) {
        state = state.copyWith(state: States.loaded);
      },
    );
  }
}
