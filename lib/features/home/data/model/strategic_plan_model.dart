import 'tasks_for_plan_details_model.dart';

class StrategicPlanModel {
  final int id;
  final String? planName;
  final String? description;
  final String? startDate;
  final String? endDate;
  final bool? status;
  final bool? isVisibleToStudents;
  final int? createdBy;
  final double? progress;
  final List<DepartmentModel> departments;
  final String? mainImage;
  final List<AttachmentModel> attachments;
  final String? createdAt;
  final List<TasksForPlanDetailsModel> tasks;

  StrategicPlanModel({
    required this.id,
    this.planName,
    this.description,
    this.startDate,
    this.endDate,
    this.status,
    this.isVisibleToStudents,
    this.createdBy,
    this.progress,
    this.departments = const [],
    this.mainImage,
    this.attachments = const [],
    this.createdAt,
    this.tasks = const [],
  });

  factory StrategicPlanModel.fromJson(Map<String, dynamic> json) {
    return StrategicPlanModel(
      id: json['id'],
      planName: json['plan_name']?.toString(),
      description: json['description']?.toString(),
      startDate: json['start_date']?.toString(),
      endDate: json['end_date']?.toString(),
      status: json['status'],
      isVisibleToStudents: json['is_visible_to_students'],
      createdBy: json['created_by'],
      progress: json['progress'] != null
          ? (json['progress'] as num).toDouble()
          : null,
      departments: DepartmentModel.fromJsonList(json['departments'] ?? []),
      mainImage: json['main_image']?.toString(),
      attachments: AttachmentModel.fromJsonList(json['attachments'] ?? []),
      tasks: TasksForPlanDetailsModel.fromJsonList(json['goals'] ?? []),
      createdAt: json['created_at']?.toString(),
    );
  }

  static List<StrategicPlanModel> fromJsonList(List json) {
    return json.map((e) => StrategicPlanModel.fromJson(e)).toList();
  }

  static StrategicPlanModel empty() {
    return StrategicPlanModel(
      id: 0,
      planName: '',
      description: '',
      startDate: null,
      endDate: null,
      status: false,
      isVisibleToStudents: false,
      createdBy: 0,
      progress: 0.0,
      departments: const [],
      mainImage: '',
      attachments: const [],
      createdAt: null,
      tasks: [],
    );
  }
}

class DepartmentModel {
  final int id;
  final String? name;

  DepartmentModel({required this.id, this.name});

  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(id: json['id'], name: json['name']?.toString());
  }

  static List<DepartmentModel> fromJsonList(List json) {
    return json.map((e) => DepartmentModel.fromJson(e)).toList();
  }

  static DepartmentModel empty() {
    return DepartmentModel(id: 0, name: '');
  }
}

class AttachmentModel {
  final int id;
  final String? fileName;
  final String? mimeType;
  final String? url;

  AttachmentModel({required this.id, this.fileName, this.mimeType, this.url});

  factory AttachmentModel.fromJson(Map<String, dynamic> json) {
    return AttachmentModel(
      id: json['id'],
      fileName: json['file_name']?.toString(),
      mimeType: json['mime_type']?.toString(),
      url: json['url']?.toString(),
    );
  }

  static List<AttachmentModel> fromJsonList(List json) {
    return json.map((e) => AttachmentModel.fromJson(e)).toList();
  }
}
