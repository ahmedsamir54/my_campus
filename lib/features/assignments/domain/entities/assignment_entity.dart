import 'package:equatable/equatable.dart';

class AssignmentEntity extends Equatable {
  final String id;
  final String courseCode;
  final String courseTitle;
  final String title;
  final String description;
  final String dueDate;
  final String dueLabel;
  final int points;
  final String status;
  final String weight;

  const AssignmentEntity({
    required this.id,
    required this.courseCode,
    required this.courseTitle,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.dueLabel,
    required this.points,
    required this.status,
    required this.weight,
  });

  bool get isSubmitted => status == 'Submitted';
  bool get isOverdue => status == 'Overdue';

  AssignmentEntity copyWith({
    String? id,
    String? courseCode,
    String? courseTitle,
    String? title,
    String? description,
    String? dueDate,
    String? dueLabel,
    int? points,
    String? status,
    String? weight,
  }) {
    return AssignmentEntity(
      id: id ?? this.id,
      courseCode: courseCode ?? this.courseCode,
      courseTitle: courseTitle ?? this.courseTitle,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      dueLabel: dueLabel ?? this.dueLabel,
      points: points ?? this.points,
      status: status ?? this.status,
      weight: weight ?? this.weight,
    );
  }

  @override
  List<Object?> get props => [
        id,
        courseCode,
        courseTitle,
        title,
        description,
        dueDate,
        dueLabel,
        points,
        status,
        weight,
      ];
}
