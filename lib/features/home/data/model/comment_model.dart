class CommentModel {
  final int id;
  final int userId;
  final int planId;

  final String name;
  final String comment;
  final String avatarUrl;
  final DateTime? createdAt;

  CommentModel({
    required this.id,
    required this.userId,
    required this.planId,
    required this.name,
    required this.comment,
    required this.avatarUrl,
    this.createdAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    final int userId = json['user_id'] ?? 0;
    final String name = json['user']?['name'] ?? '';
    return CommentModel(
      id: json['id'] ?? 0,
      userId: userId,
      planId: json['strategic_plan_id'] ?? 0,
      name: name,
      comment: json['comment'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      avatarUrl: _generateAvatar(userId, name).toString(),
    );
  }

  static List<CommentModel> fromJsonList(List json) {
    return json.map((e) => CommentModel.fromJson(e)).toList();
  }

  static String _generateAvatar(int userId, String name) {
    return "https://ui-avatars.com/api/?name=$name&background=random";
  }

  static CommentModel empty() {
    return CommentModel(
      id: 0,
      userId: 0,
      planId: 0,
      name: '',
      comment: '',
      createdAt: null,
      avatarUrl: '',
    );
  }
}
