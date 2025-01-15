import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:industry_project/components/reusable_map.dart'; // Import the reusable CustomMap component
import 'package:industry_project/plot_screen.dart';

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

  void _searchAddress() {
    String searchText = _searchController.text.toLowerCase();
    for (var work in widget.workPointList.value) {
      if (work.address.toLowerCase().contains(searchText)) {
        _mapController.move(LatLng(work.latitude, work.longitude), 19);
        return;
      }
    }
    debugPrint('Address not found among markers.');
  }

  List<Marker> _buildMarkers() {
    return widget.workPointList.value.map((work) {
      return Marker(
        point: LatLng(work.latitude, work.longitude),
        width: 60,
        height: 60,
        child: GestureDetector(
          onTap: () => _showWorkDetails(context, work),
          child: Image.asset(
            'assets/marker.png',
            width: 60,
            height: 60,
          ),
        ),
      );
    }).toList();
  }

  void _showWorkDetails(BuildContext context, WorkDto work) {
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
                work.address,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'Tiles Removed: ${work.numberOfTiles}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Area: ${(work.numberOfTiles * 0.09).toStringAsFixed(2)} m²',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://cloud.funda.nl/valentina_media/195/716/017_360x240.jpg',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // Add "See More" action here
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PlotSpecificData(workDto: work,)
                    )
                  );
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
            ],
          ),
        ),
      ),
    );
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
          CustomMap(
            markers: _buildMarkers(),
            initialCenter: const LatLng(51.419367, 5.458575),
            mapController: _mapController,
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
}
