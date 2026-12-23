import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/messaging_models.dart';

abstract class MessagingRemoteDataSource {
  Future<List<MessageChannelModel>> getChannels();
}

class MessagingRemoteDataSourceImpl implements MessagingRemoteDataSource {
  final String assetPath;

  MessagingRemoteDataSourceImpl({
    this.assetPath = 'assets/mock_data/messaging_mock.json',
  });

  @override
  Future<List<MessageChannelModel>> getChannels() async {
    try {
      await Future.delayed(const Duration(milliseconds: 250));
      final jsonString = await rootBundle.loadString(assetPath);
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      final list = decoded['channels'] as List<dynamic>? ?? [];
      return list
          .map(
            (item) =>
                MessageChannelModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to load messages: ${e.toString()}',
      );
    }
  }
}
