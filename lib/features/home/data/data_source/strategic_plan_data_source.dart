import '../../../../core/network/remote_request.dart';
import '../../../../core/network/urls.dart';
import '../model/comment_model.dart';
import '../model/strategic_plan_model.dart';

class StrategicPlanRemoteDataSource {
  StrategicPlanRemoteDataSource();

  Future<List<StrategicPlanModel>> getAllStrategicPlan() async {
    final response = await RemoteRequest.getData(url: AppURL.strategicPlans);
    return StrategicPlanModel.fromJsonList(response.data['data']);
  }

  Future<StrategicPlanModel> getStrategicPlanDetails(int planId) async {
    final response = await RemoteRequest.getData(
      url: "${AppURL.strategicPlans}/$planId",
    );
    return StrategicPlanModel.fromJson(response.data['data']);
  }

  Future<List<CommentModel>> getAllComments(int planId) async {
    final response = await RemoteRequest.getData(
      url: "${AppURL.strategicPlans}/$planId${AppURL.comments}",
    );
    return CommentModel.fromJsonList(response.data['data']);
  }

  Future<CommentModel> addComment({
    required int planId,
    required String comment,
  }) async {
    final response = await RemoteRequest.postData(
      path: AppURL.comments,
      data: {"strategic_plan_id": planId, "comment": comment},
    );
    return CommentModel.fromJson(response.data['data']);
  }
}
