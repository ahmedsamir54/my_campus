import 'package:equatable/equatable.dart';
import '../../domain/entities/dashboard_entities.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final DashboardDataEntity data;
  final String? registrationError;

  const DashboardLoaded({
    required this.data,
    this.registrationError,
  });

  @override
  List<Object?> get props => [data, registrationError];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError({required this.message});

  @override
  List<Object?> get props => [message];
}
