import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/notice_model.dart';

abstract class NoticesRemoteDataSource {
  Future<List<NoticeModel>> getNotices();
}

class NoticesRemoteDataSourceImpl implements NoticesRemoteDataSource {
  final String assetPath;

  NoticesRemoteDataSourceImpl({
    this.assetPath = 'assets/mock_data/notices_mock.json',
  });

  @override
  Future<List<NoticeModel>> getNotices() async {
    try {
      await Future.delayed(const Duration(milliseconds: 250));
      final jsonString = await rootBundle.loadString(assetPath);
      final Map<String, dynamic> decoded =
          json.decode(jsonString) as Map<String, dynamic>;
      final List<dynamic> list = decoded['notices'] as List<dynamic>? ?? [];
      return list
          .map((item) => NoticeModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to load notices: ${e.toString()}',
      );
    }
  }
}
