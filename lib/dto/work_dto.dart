// All rights reserved

class WorkDto {
  String address;
  int time;
  double area;
  double latitude;
  double longitude;
  int numberOfTiles;
  List<String> images;
  List<String> plants;

  WorkDto({
    required this.address,
    required this.time,
    required this.area,
    required this.latitude,
    required this.longitude,
    required this.numberOfTiles,
    required this.images,
    required this.plants,
  });

  static WorkDto fromJson(Map<String, dynamic> json) {
    return WorkDto(
      address: json['address'] ?? '',
      time: json['time'] ?? 0,
      area: json['area'] ?? 0.0,
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      numberOfTiles: json['numberOfTiles'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
      plants: List<String>.from(json['plants'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'time': time,
      'area': area,
      'latitude': latitude,
      'longitude': longitude,
      'numberOfTiles': numberOfTiles,
      'images': images,
      'plants': plants
    };
  }

  @override
  String toString() {
    return 'WorkDto{address: $address, time: $time, area: $area, latitude: $latitude, longitude: $longitude, numberOfTiles: $numberOfTiles, images: $images, plants: $plants}';
  }
}
