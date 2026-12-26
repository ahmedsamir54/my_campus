import 'package:equatable/equatable.dart';

class CampusServiceEntity extends Equatable {
  final String id;
  final String name;
  final String category;
  final String location;
  final String hours;
  final String status;
  final String contact;
  final String description;
  final String iconCode;

  const CampusServiceEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.hours,
    required this.status,
    required this.contact,
    required this.description,
    required this.iconCode,
  });

  bool get isOpen => status == 'Open' || status == 'Active';

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        location,
        hours,
        status,
        contact,
        description,
        iconCode,
      ];
}
