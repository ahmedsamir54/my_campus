import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/assignment_model.dart';

abstract class AssignmentsRemoteDataSource {
  Future<List<AssignmentModel>> getAssignments();
}

class AssignmentsRemoteDataSourceImpl implements AssignmentsRemoteDataSource {
  final String assetPath;

  AssignmentsRemoteDataSourceImpl({
    this.assetPath = 'assets/mock_data/assignments_mock.json',
  });

  @override
  Future<List<AssignmentModel>> getAssignments() async {
    try {
      await Future.delayed(const Duration(milliseconds: 250));
      final jsonString = await rootBundle.loadString(assetPath);
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      final list = decoded['assignments'] as List<dynamic>? ?? [];
      return list
          .map((item) => AssignmentModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to load assignments: ${e.toString()}',
      );
    }
  }
}
