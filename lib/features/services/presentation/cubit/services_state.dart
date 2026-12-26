import 'package:equatable/equatable.dart';
import '../../domain/entities/campus_service_entity.dart';

abstract class ServicesState extends Equatable {
  const ServicesState();

  @override
  List<Object?> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<CampusServiceEntity> allServices;
  final String selectedCategory;

  const ServicesLoaded({
    required this.allServices,
    this.selectedCategory = 'All',
  });

  List<String> get categories {
    final cats = <String>{'All'};
    for (final service in allServices) {
      cats.add(service.category);
    }
    return cats.toList();
  }

  List<CampusServiceEntity> get filteredServices {
    if (selectedCategory == 'All') return allServices;
    return allServices
        .where((s) => s.category == selectedCategory)
        .toList();
  }

  ServicesLoaded copyWith({
    List<CampusServiceEntity>? allServices,
    String? selectedCategory,
  }) {
    return ServicesLoaded(
      allServices: allServices ?? this.allServices,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [allServices, selectedCategory];
}

class ServicesError extends ServicesState {
  final String message;

  const ServicesError({required this.message});

  @override
  List<Object?> get props => [message];
}
