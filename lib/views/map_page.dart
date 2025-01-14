// All rights reserved

import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
//import 'package:industry_project/components/map_viewer.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapPage extends StatefulWidget {
  final ValueNotifier<List<WorkDto>> workPointList;
  const MapPage({super.key, required this.workPointList});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  // Placeholder data for plots
  final List<Map<String, dynamic>> plots = [
    {
      'id': 1,
      'address': 'Stevenstraat 1',
      'location': const LatLng(51.4195, 5.4586),
      'Tiles Removed': 23,
      'Area': "1.98m2",
      'image': ['assets/house.jpg'],
    },
    {
      'id': 2,
      'address': 'Stevenstraat 2',
      'location': const LatLng(51.4200, 5.4590),
      'Tiles Removed': 25,
      'Area': "2m2",
      'image': ['assets/house.jpg'],
    },
  ];

  void _searchAddress() {
    String searchText = _searchController.text.toLowerCase();
    for (var plot in plots) {
      if (plot['address'].toLowerCase().contains(searchText)) {
        _mapController.move(plot['location'], 19);
        return;
      }
    }
    debugPrint('Address not found among markers.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _appDelegate.getColor("Background"),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: _appDelegate.getColor("Background").withOpacity(0.3),
        elevation: 0,
        title: const AutoText(
          "Map",
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        foregroundColor: _appDelegate.getColor("Text"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: const MapOptions(
              initialCenter: LatLng(51.419367, 5.458575), // Center the map over Bennekel
              initialZoom: 15,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.fontys.buurtwerf',
              ),
              MarkerLayer(
                markers: plots.map((plot) {
                  return Marker(
                    point: plot['location'],
                    width: 60,
                    height: 60,
                    child: GestureDetector(
                      onTap: () => _showPlotDetails(context, plot),
                      child: Image.asset(
                        'assets/marker.png',
                        width: 60,
                        height: 60,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                 BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search by address',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _searchAddress,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPlotDetails(BuildContext context, Map<String, dynamic> plot) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF006B1B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                plot['address'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tiles Removed: ${plot['Tiles Removed']}',
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
              Text(
                'Area Cleaned up: ${plot['Area']}m²',
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  plot['image'][0],
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Add your "See More" action here
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'See more',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}