import '../../domain/entities/campus_service_entity.dart';

class CampusServiceModel extends CampusServiceEntity {
  const CampusServiceModel({
    required super.id,
    required super.name,
    required super.category,
    required super.location,
    required super.hours,
    required super.status,
    required super.contact,
    required super.description,
    required super.iconCode,
  });

  factory CampusServiceModel.fromJson(Map<String, dynamic> json) {
    return CampusServiceModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? 'Campus',
      location: json['location'] as String? ?? '',
      hours: json['hours'] as String? ?? '',
      status: json['status'] as String? ?? 'Open',
      contact: json['contact'] as String? ?? '',
      description: json['description'] as String? ?? '',
      iconCode: json['iconCode'] as String? ?? 'library',
    );
  }
}
