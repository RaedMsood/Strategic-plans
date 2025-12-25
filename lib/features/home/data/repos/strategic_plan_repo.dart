import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../data_source/strategic_plan_data_source.dart';
import '../model/comment_model.dart';
import '../model/strategic_plan_model.dart';

class StrategicPlanReposaitory {
  final StrategicPlanRemoteDataSource _remote =
      StrategicPlanRemoteDataSource();

  Future<Either<DioException, List<StrategicPlanModel>>>
  getAllStrategicPlan() async {
    try {
      final remote = await _remote.getAllStrategicPlan();
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }

  Future<Either<DioException, StrategicPlanModel>> getStrategicPlanDetails(
    int planId,
  ) async {
    try {
      final remote = await _remote.getStrategicPlanDetails(
        planId,
      );
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }

  Future<Either<DioException, List<CommentModel>>> getAllComments(
    int planId,
  ) async {
    try {
      final remote = await _remote.getAllComments(planId);
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }

  Future<Either<DioException, CommentModel>> addComment({
    required int planId,
    required String comment,
  }) async {
    try {
      final remote = await _remote.addComment(
        planId: planId,
        comment: comment,
      );
      return Right(remote);
    } on DioException catch (e) {
      return Left(e);
    }
  }
}
