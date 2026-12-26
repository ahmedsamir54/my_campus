import 'package:equatable/equatable.dart';

class SemesterGpaEntity extends Equatable {
  final String label;
  final String term;
  final double gpa;
  final int credits;

  const SemesterGpaEntity({
    required this.label,
    required this.term,
    required this.gpa,
    required this.credits,
  });

  @override
  List<Object?> get props => [label, term, gpa, credits];
}

class CourseGradeEntity extends Equatable {
  final String code;
  final String title;
  final int credits;
  final String grade;
  final double points;

  const CourseGradeEntity({
    required this.code,
    required this.title,
    required this.credits,
    required this.grade,
    required this.points,
  });

  @override
  List<Object?> get props => [code, title, credits, grade, points];
}

class AcademicsDataEntity extends Equatable {
  final double cgpa;
  final double maxGpa;
  final int earnedCredits;
  final int totalCredits;
  final int currentTermCredits;
  final String academicStanding;
  final List<SemesterGpaEntity> semesters;
  final List<CourseGradeEntity> courses;

  const AcademicsDataEntity({
    required this.cgpa,
    required this.maxGpa,
    required this.earnedCredits,
    required this.totalCredits,
    required this.currentTermCredits,
    required this.academicStanding,
    required this.semesters,
    required this.courses,
  });

  @override
  List<Object?> get props => [
        cgpa,
        maxGpa,
        earnedCredits,
        totalCredits,
        currentTermCredits,
        academicStanding,
        semesters,
        courses,
      ];
}
