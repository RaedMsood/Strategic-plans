import 'package:dartz/dartz.dart';
import '../../../../core/network/remote_request.dart';
import '../../../../core/network/urls.dart';
import '../model/my_tasks_data.dart';

class MyTasksDataSource {
  Future<List<MyTasksData>> getTasksTypeFilter({
    required int filterType,
  }) async {
    final response = await RemoteRequest.getData(
      url: AppURL.getTasks,
      query: {'status_id': filterType},
    );

    return MyTasksData.fromJsonList(response.data['data']);
  }

  Future<MyTasksData> myTaskDetails({required int id}) async {
    final response = await RemoteRequest.getData(url: "${AppURL.getTasks}/$id");
    return MyTasksData.fromJson(response.data['data']);
  }

  Future<Unit> updateTaskCompletion({
    required int taskId,
    required int statusId,
    required double completionRate,
  }) async {
    await RemoteRequest.putData(
      path: "${AppURL.getTasks}/$taskId",
      data: {"status_id": statusId, 'completion_rate': completionRate},
    );
    return Future.value(unit);
  }
}
