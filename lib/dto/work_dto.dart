// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.

class WorkDto {
  String address;
  final DateTime date;
  double latitude;
  double longitude;
  int numberOfTiles;

  WorkDto({
    required this.address,
    required this.date,
    this.latitude = 0,
    this.longitude = 0,
    this.numberOfTiles = 0,
  });

  static WorkDto fromJson(Map<String, dynamic> json) {
    return WorkDto(
      address: json['address'],
      date: DateTime.parse(json['date']),
      latitude: json['latitude'] ?? 0,
      longitude: json['longitude'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'date':
          "${date.year}-${date.month.toString().length == 1 ? '0${date.month}' : date.month}-${date.day.toString().length == 1 ? '0${date.day}' : date.day}",
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  @override
  String toString() {
    return 'WorkDto{address: $address, date: $date, latitude: $latitude, longitude: $longitude, numberOfTiles: $numberOfTiles}';
  }
}
