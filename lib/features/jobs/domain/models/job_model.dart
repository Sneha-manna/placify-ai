class JobModel {
  final String id;
  final String userId;
  final String company;
  final String role;
  final String status;
  final DateTime appliedDate;
  final String? notes;

  JobModel({
    required this.id,
    required this.userId,
    required this.company,
    required this.role,
    required this.status, // Applied, Interview, Offered, Rejected
    required this.appliedDate,
    this.notes,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      company: json['company'] as String,
      role: json['role'] as String,
      status: json['status'] as String,
      appliedDate: DateTime.parse(json['appliedDate'] as String),
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'company': company,
      'role': role,
      'status': status,
      'appliedDate': appliedDate.toIso8601String(),
      'notes': notes,
    };
  }
}
