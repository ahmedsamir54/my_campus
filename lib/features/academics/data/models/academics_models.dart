import '../../domain/entities/academics_entities.dart';

class SemesterGpaModel extends SemesterGpaEntity {
  const SemesterGpaModel({
    required super.label,
    required super.term,
    required super.gpa,
    required super.credits,
  });

  factory SemesterGpaModel.fromJson(Map<String, dynamic> json) {
    return SemesterGpaModel(
      label: json['label'] as String? ?? '',
      term: json['term'] as String? ?? '',
      gpa: (json['gpa'] as num?)?.toDouble() ?? 0.0,
      credits: json['credits'] as int? ?? 0,
    );
  }
}

class CourseGradeModel extends CourseGradeEntity {
  const CourseGradeModel({
    required super.code,
    required super.title,
    required super.credits,
    required super.grade,
    required super.points,
  });

  factory CourseGradeModel.fromJson(Map<String, dynamic> json) {
    return CourseGradeModel(
      code: json['code'] as String? ?? '',
      title: json['title'] as String? ?? '',
      credits: json['credits'] as int? ?? 0,
      grade: json['grade'] as String? ?? '',
      points: (json['points'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class AcademicsDataModel extends AcademicsDataEntity {
  const AcademicsDataModel({
    required super.cgpa,
    required super.maxGpa,
    required super.earnedCredits,
    required super.totalCredits,
    required super.currentTermCredits,
    required super.academicStanding,
    required super.semesters,
    required super.courses,
  });

  factory AcademicsDataModel.fromJson(Map<String, dynamic> json) {
    final rawSemesters = json['semesters'] as List<dynamic>? ?? [];
    final rawCourses = json['courses'] as List<dynamic>? ?? [];

    return AcademicsDataModel(
      cgpa: (json['cgpa'] as num?)?.toDouble() ?? 0.0,
      maxGpa: (json['maxGpa'] as num?)?.toDouble() ?? 4.0,
      earnedCredits: json['earnedCredits'] as int? ?? 0,
      totalCredits: json['totalCredits'] as int? ?? 136,
      currentTermCredits: json['currentTermCredits'] as int? ?? 18,
      academicStanding: json['academicStanding'] as String? ?? '',
      semesters: rawSemesters
          .map((s) => SemesterGpaModel.fromJson(s as Map<String, dynamic>))
          .toList(),
      courses: rawCourses
          .map((c) => CourseGradeModel.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}
