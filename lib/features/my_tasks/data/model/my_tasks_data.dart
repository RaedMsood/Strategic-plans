import '../../../home/data/model/strategic_plan_model.dart';

class MyTasksData {
  final int id;
  final int? planId;
  final String? goalName;
  final String? description;
  final int? value;
  final int? completionRate;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? duration;
  final int? statusId;
  final String? department;
  final DateTime? createdAt;
  final StrategicPlanModel? plan;
  final String? userName;
  final String? statusName;
  final String? creatorName;
  final num progress;

  MyTasksData({
    required this.id,
    this.planId,
    this.goalName,
    this.description,
    this.value,
    this.completionRate,
    this.startDate,
    this.endDate,
    this.duration,
    this.statusId,
    this.department,
    this.userName,
    this.createdAt,
    this.plan,
    this.statusName,
    this.creatorName,
    required this.progress,
  });

  factory MyTasksData.fromJson(Map<String, dynamic> json) {
    return MyTasksData(
      id: json['id'],
      planId: json['plan_id'],
      goalName: json['goal_name']?.toString(),
      description: json['description']?.toString(),
      value: json['value'],
      completionRate: json['completion_rate'],
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'])
          : null,
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'])
          : null,
      duration: json['duration'],
      statusId: json['status_id'],
      department: json['department']['name'],

      userName: json['user']['name']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      plan: json['plan'] == null
          ? StrategicPlanModel.empty()
          : StrategicPlanModel.fromJson(json['plan'] as Map<String, dynamic>),
      statusName: json['latest_status_log']['status']?.toString(),
      creatorName: json['creator'] == null ? '' : json['creator']['name'] ?? '',
      progress: json['completion_rate'] ?? 0,
    );
  }

  static List<MyTasksData> fromJsonList(List json) {
    return json.map((e) => MyTasksData.fromJson(e)).toList();
  }

  factory MyTasksData.empty() {
    return MyTasksData(
      id: 0,
      goalName: '',
      description: '',
      startDate: null,
      endDate: null,
      createdAt: null,
      creatorName: '',
      progress: 0,
    );
  }
}

