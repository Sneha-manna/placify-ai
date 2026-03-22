class ResumeModel {
  final String id;
  final String userId;
  final String title;
  final Map<String, dynamic> data;
  final DateTime updatedAt;
  final int atsScore;

  ResumeModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.data,
    required this.updatedAt,
    this.atsScore = 0,
  });

  factory ResumeModel.fromJson(Map<String, dynamic> json) {
    return ResumeModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      data: json['data'] as Map<String, dynamic>? ?? {},
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      atsScore: json['atsScore'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'data': data,
      'updatedAt': updatedAt.toIso8601String(),
      'atsScore': atsScore,
    };
  }
}
