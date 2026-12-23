import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/campus_service_model.dart';

abstract class ServicesRemoteDataSource {
  Future<List<CampusServiceModel>> getServices();
}

class ServicesRemoteDataSourceImpl implements ServicesRemoteDataSource {
  final String assetPath;

  ServicesRemoteDataSourceImpl({
    this.assetPath = 'assets/mock_data/services_mock.json',
  });

  @override
  Future<List<CampusServiceModel>> getServices() async {
    try {
      await Future.delayed(const Duration(milliseconds: 200));
      final jsonString = await rootBundle.loadString(assetPath);
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      final list = decoded['services'] as List<dynamic>? ?? [];
      return list
          .map(
            (item) =>
                CampusServiceModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to load campus services: ${e.toString()}',
      );
    }
  }
}
