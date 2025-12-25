class TasksForPlanDetailsModel {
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
  final int? departmentId;
  final int? userId;
  final DateTime? createdAt;

  TasksForPlanDetailsModel({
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
    this.departmentId,
    this.userId,
    this.createdAt,
  });

  factory TasksForPlanDetailsModel.fromJson(Map<String, dynamic> json) {
    return TasksForPlanDetailsModel(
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
      departmentId: json['department_id'],
      userId: json['user_id'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  static List<TasksForPlanDetailsModel> fromJsonList(List json) {
    return json.map((e) => TasksForPlanDetailsModel.fromJson(e)).toList();
  }
}
