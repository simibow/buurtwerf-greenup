// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_project/dto/work_dto.dart';

void main() {
  group('WorkDto', () {
    test('fromJson creates a valid WorkDto object', () {
      final json = {
        'address': '123 Main St',
        'date': '2024-01-01',
        'latitude': 12.34,
        'longitude': 56.78,
      };

      final workDto = WorkDto.fromJson(json);

      expect(workDto.address, '123 Main St');
      expect(workDto.date, DateTime(2024, 1, 1));
      expect(workDto.latitude, 12.34);
      expect(workDto.longitude, 56.78);
      expect(workDto.numberOfTiles, 0);
    });

    test('toJson returns a valid JSON map', () {
      final workDto = WorkDto(
        address: '123 Main St',
        date: DateTime(2024, 1, 1),
        latitude: 12.34,
        longitude: 56.78,
      );

      final json = workDto.toJson();

      expect(json['address'], '123 Main St');
      expect(json['date'], '2024-01-01');
      expect(json['latitude'], 12.34);
      expect(json['longitude'], 56.78);
    });

    test('toString returns a correct string representation', () {
      final workDto = WorkDto(
        address: '123 Main St',
        date: DateTime(2024, 1, 1),
        latitude: 12.34,
        longitude: 56.78,
      );

      final string = workDto.toString();

      expect(string,
          'WorkDto{address: 123 Main St, date: 2024-01-01 00:00:00.000, latitude: 12.34, longitude: 56.78, numberOfTiles: 0}');
    });

    test('fromJson handles missing optional fields', () {
      final json = {
        'address': '123 Main St',
        'date': '2024-01-01',
      };

      final workDto = WorkDto.fromJson(json);

      expect(workDto.address, '123 Main St');
      expect(workDto.date, DateTime(2024, 1, 1));
      expect(workDto.latitude, 0);
      expect(workDto.longitude, 0);
      expect(workDto.numberOfTiles, 0);
    });

    test('fromJson throws an error for invalid date format', () {
      final json = {
        'address': '123 Main St',
        'date': 'invalid-date',
        'latitude': 12.34,
        'longitude': 56.78,
      };

      expect(() => WorkDto.fromJson(json), throwsFormatException);
    });
  });
}
