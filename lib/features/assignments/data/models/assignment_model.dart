import '../../domain/entities/assignment_entity.dart';

class AssignmentModel extends AssignmentEntity {
  const AssignmentModel({
    required super.id,
    required super.courseCode,
    required super.courseTitle,
    required super.title,
    required super.description,
    required super.dueDate,
    required super.dueLabel,
    required super.points,
    required super.status,
    required super.weight,
  });

  factory AssignmentModel.fromJson(Map<String, dynamic> json) {
    return AssignmentModel(
      id: json['id'] as String? ?? '',
      courseCode: json['courseCode'] as String? ?? '',
      courseTitle: json['courseTitle'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      dueDate: json['dueDate'] as String? ?? '',
      dueLabel: json['dueLabel'] as String? ?? '',
      points: json['points'] as int? ?? 0,
      status: json['status'] as String? ?? 'Pending',
      weight: json['weight'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseCode': courseCode,
      'courseTitle': courseTitle,
      'title': title,
      'description': description,
      'dueDate': dueDate,
      'dueLabel': dueLabel,
      'points': points,
      'status': status,
      'weight': weight,
    };
  }
}
