import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/academics_models.dart';

abstract class AcademicsRemoteDataSource {
  Future<AcademicsDataModel> getAcademicsData();
}

class AcademicsRemoteDataSourceImpl implements AcademicsRemoteDataSource {
  final String assetPath;

  AcademicsRemoteDataSourceImpl({
    this.assetPath = 'assets/mock_data/academics_mock.json',
  });

  @override
  Future<AcademicsDataModel> getAcademicsData() async {
    try {
      await Future.delayed(const Duration(milliseconds: 200));
      final jsonString = await rootBundle.loadString(assetPath);
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      return AcademicsDataModel.fromJson(decoded);
    } catch (e) {
      throw ServerException(
        message: 'Failed to load academic records: ${e.toString()}',
      );
    }
  }
}
