import 'package:equatable/equatable.dart';
import '../../domain/entities/academics_entities.dart';

abstract class AcademicsState extends Equatable {
  const AcademicsState();

  @override
  List<Object?> get props => [];
}

class AcademicsInitial extends AcademicsState {}

class AcademicsLoading extends AcademicsState {}

class AcademicsLoaded extends AcademicsState {
  final AcademicsDataEntity data;
  final double targetTermGpa;
  final double projectedCgpa;

  const AcademicsLoaded({
    required this.data,
    required this.targetTermGpa,
    required this.projectedCgpa,
  });

  AcademicsLoaded copyWith({
    AcademicsDataEntity? data,
    double? targetTermGpa,
    double? projectedCgpa,
  }) {
    return AcademicsLoaded(
      data: data ?? this.data,
      targetTermGpa: targetTermGpa ?? this.targetTermGpa,
      projectedCgpa: projectedCgpa ?? this.projectedCgpa,
    );
  }

  @override
  List<Object?> get props => [data, targetTermGpa, projectedCgpa];
}

class AcademicsError extends AcademicsState {
  final String message;

  const AcademicsError({required this.message});

  @override
  List<Object?> get props => [message];
}
