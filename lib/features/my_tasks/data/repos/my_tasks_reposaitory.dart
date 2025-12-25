import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../data_source/my_tasks_data_source.dart';
import '../model/my_tasks_data.dart';

class MyTasksReposaitory {
  final MyTasksDataSource myBookingsDataSource = MyTasksDataSource();

  Future<Either<DioException, List<MyTasksData>>> getTasksTypeFilter({
    required int filterType,
  }) async {
    try {
      final remote = await myBookingsDataSource.getTasksTypeFilter(
        filterType: filterType,
      );
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }

  Future<Either<DioException, MyTasksData>> myTaskDetails({
    required int id,
  }) async {
    try {
      final remote = await myBookingsDataSource.myTaskDetails(id: id);
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }

  Future<Either<DioException, Unit>> updateTaskCompletion({
    required int taskId,
    required int statusId,
    required double completionRate,
  }) async {
    try {
      final remote = await myBookingsDataSource.updateTaskCompletion(
        taskId: taskId,
        statusId: statusId,
        completionRate: completionRate,
      );
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }
}
