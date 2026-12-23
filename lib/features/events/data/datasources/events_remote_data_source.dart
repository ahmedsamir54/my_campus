import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/event_model.dart';

abstract class EventsRemoteDataSource {
  Future<List<EventModel>> getEvents();
}

class EventsRemoteDataSourceImpl implements EventsRemoteDataSource {
  final String assetPath;

  EventsRemoteDataSourceImpl({
    this.assetPath = 'assets/mock_data/events_mock.json',
  });

  @override
  Future<List<EventModel>> getEvents() async {
    try {
      await Future.delayed(const Duration(milliseconds: 250));
      final jsonString = await rootBundle.loadString(assetPath);
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      final list = decoded['events'] as List<dynamic>? ?? [];
      return list
          .map((item) => EventModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to load events: ${e.toString()}',
      );
    }
  }
}
