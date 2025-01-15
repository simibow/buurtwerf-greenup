// All rights reserved

import 'package:flutter_test/flutter_test.dart';
//import 'package:industry_project/dto/work_dto.dart';

void main() {
  group('WorkDto', () {
    // test('fromJson creates a valid WorkDto object', () {
    //   final json = {
    //     'address': '123 Main St',
    //     'time': 1726347600000,
    //     'latitude': 12.34,
    //     'longitude': 56.78,
    //     'numberOfTiles': 30,
    //     'area': 10.0,
    //     'images': ["https://i.natgeofe.com/n/548467d8-c5f1-4551-9f58-6817a8d2c45e/NationalGeographic_2572187_3x2.jpg"],
    //     'plants': ['Lavender', 'Oak'],
    //   };

    //   final workDto = WorkDto.fromJson(json);

    //   expect(workDto.address, '123 Main St');
    //   expect(workDto.time, 1726347600000);
    //   expect(workDto.latitude, 12.34);
    //   expect(workDto.longitude, 56.78);
    //   expect(workDto.numberOfTiles, 30);
    //   expect(workDto.area, 10.0);
    //   expect(workDto.images, ['https://i.natgeofe.com/n/548467d8-c5f1-4551-9f58-6817a8d2c45e/NationalGeographic_2572187_3x2.jpg']);
    //   expect(workDto.plants, ['Lavender', 'Oak']);
    // });

    // test('toJson returns a valid JSON map', () {
    //   final workDto = WorkDto(
    //     address: '123 Main St',
    //     time: 1726347600000,
    //     area: 10.0,
    //     latitude: 12.34,
    //     longitude: 56.78,
    //     numberOfTiles: 30,
    //     images: ["https://i.natgeofe.com/n/548467d8-c5f1-4551-9f58-6817a8d2c45e/NationalGeographic_2572187_3x2.jpg"],
    //     plants: ["Lavender", "Oak"]
    //   );

    //   final json = workDto.toJson();

    //   expect(json['address'], '123 Main St');
    //   expect(json['time'], 1726347600000);
    //   expect(json['latitude'], 12.34);
    //   expect(json['longitude'], 56.78);
    //   expect(json['numberOfTiles'], 30);
    //   expect(json['area'], 10.0);
    //   expect(json['images'], ["https://i.natgeofe.com/n/548467d8-c5f1-4551-9f58-6817a8d2c45e/NationalGeographic_2572187_3x2.jpg"]);
    //   expect(json['plants'], ['Lavender', 'Oak']);
    // });

    // test('toString returns a correct string representation', () {
    //   final workDto = WorkDto(
    //     address: '123 Main St',
    //     time: 1726347600000,
    //     area: 10,
    //     latitude: 12.34,
    //     longitude: 56.78,
    //     numberOfTiles: 30,
    //     images: ["https://images.squarespace-cdn.com/content/58aa4fc51e5b6ce697e5bf40/1562931739073-I9TEQFMCIUQUE4V4WNBY/House+-+dutch+gardens.jpg?format=1500w&content-type=image%2Fjpeg"],
    //     plants: ["Lavender", "Oak"]
    //   );

    //   final string = workDto.toString();

    //   expect(string,
    //       'WorkDto{address: 123 Main St, time: 1726347600000, area: 10, latitude: 12.34, longitude: 56.78, numberOfTiles: 30, images: ["https://images.squarespace-cdn.com/content/58aa4fc51e5b6ce697e5bf40/1562931739073-I9TEQFMCIUQUE4V4WNBY/House+-+dutch+gardens.jpg?format=1500w&content-type=image%2Fjpeg"], plants: ["Lavender", "Oak"]}');
    // });

    // test('fromJson handles missing optional fields', () {
    //   final json = {
    //     'address': '123 Main St',
    //     'time': 1726347600000,
    //   };

    //   final workDto = WorkDto.fromJson(json);

    //   expect(workDto.address, '123 Main St');
    //   expect(workDto.time, 1726347600000);
    //   expect(workDto.latitude, 12.34);
    //   expect(workDto.longitude, 56.78);
    //   expect(workDto.numberOfTiles, 30);
    //   expect(workDto.area, 10.0);
    //   expect(workDto.images, ["https://images.squarespace-cdn.com/content/58aa4fc51e5b6ce697e5bf40/1562931739073-I9TEQFMCIUQUE4V4WNBY/House+-+dutch+gardens.jpg?format=1500w&content-type=image%2Fjpeg"]);
    //   expect(workDto.plants, ["Lavender", "Oak"]);
    // });

    // test('fromJson throws an error for invalid date format', () {
    //   final json = {
    //     'address': '123 Main St',
    //     'time': 'invalid-date',
    //     'latitude': 12.34,
    //     'longitude': 56.78,
    //     'numberOfTiles': 30,
    //     'area': 10.0,
    //     'images': ["https://images.squarespace-cdn.com/content/58aa4fc51e5b6ce697e5bf40/1562931739073-I9TEQFMCIUQUE4V4WNBY/House+-+dutch+gardens.jpg?format=1500w&content-type=image%2Fjpeg"],
    //     'plants': ["Lavender", "Oak"]
    //   };

    //   expect(() => WorkDto.fromJson(json), throwsFormatException);
    // });
  });
}
