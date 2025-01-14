import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CustomMap extends StatelessWidget {
  final List<Marker> markers;
  final LatLng initialCenter;
  final double initialZoom;
  final MapController? mapController;

  const CustomMap({
    Key? key,
    required this.markers,
    required this.initialCenter,
    this.initialZoom = 15,
    this.mapController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: mapController ?? MapController(),
      options: MapOptions(
        initialCenter: initialCenter,
        initialZoom: initialZoom,
      ),
      children: [
        TileLayer(
          minZoom: 1,
          maxZoom: 25,
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.app',
        ),
        MarkerLayer(markers: markers),
      ],
    );
  }
}
