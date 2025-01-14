import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:latlong2/latlong.dart';
import 'package:industry_project/components/reusable_map.dart';
import 'package:flutter_map/flutter_map.dart';

class MapViewer extends StatefulWidget {
  final ValueNotifier<List<WorkDto>> workPointList;

  const MapViewer({
    super.key,
    required this.workPointList,
  });

  @override
  State<MapViewer> createState() => _MapViewerState();
}

class _MapViewerState extends State<MapViewer> {
  final double _zoom = 18;
  final List<LatLng> _latLngList = [];
  final ValueNotifier<bool> _markersHasLoaded = ValueNotifier(false);
  final ValueNotifier<int> _markerIndex = ValueNotifier(0);

  List<Marker> _markers = [];

  void initMarkers() async {
    setState(() {
      _markersHasLoaded.value = false;
    });
    _latLngList.clear(); // Clear the list before adding new points
    for (var work in widget.workPointList.value) {
      _latLngList.add(LatLng(work.latitude, work.longitude));
    }
    await Future.delayed(const Duration(seconds: 1));

    _markers = _latLngList.map((point) {
      return Marker(
        point: point,
        width: 60,
        height: 60,
        child: CustomMarker(
          index: _latLngList.indexOf(point),
          markerIndex: _markerIndex,
          workPointList: widget.workPointList,
          showWorkDetails: _showWorkDetails,
        ),
      );
    }).toList();

    _markersHasLoaded.value = true;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    initMarkers();
    widget.workPointList.addListener(() {
      initMarkers(); // Reinitialize markers when the workPointList changes
    });
    _markerIndex.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Loader(
      value: _markersHasLoaded,
      icon: Icons.map,
      page: CustomMap(
        markers: _markers,
        initialCenter: _latLngList.isNotEmpty ? _latLngList.first : const LatLng(0, 0),
        initialZoom: _zoom,
      ),
    );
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
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    'Tiles Removed: ${work.numberOfTiles}',
    style: const TextStyle(fontSize: 16, color: Colors.white, fontFamily: 'Travelling'),
    ),
    ],
    ),
    Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    'Area: ${(work.numberOfTiles * 0.09).toStringAsFixed(2)} m²',
    style: const TextStyle(fontSize: 16, color: Colors.white, fontFamily: 'Travelling'),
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
    SizedBox(
    width: double.infinity,
    child: ElevatedButton(
    onPressed: () {
    // Add "See More" action here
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

class CustomMarker extends StatefulWidget {
  final int index;
  final ValueNotifier<int> markerIndex;
  final ValueNotifier<List<WorkDto>> workPointList;
  final void Function(BuildContext, WorkDto) showWorkDetails;

  const CustomMarker({
    super.key,
    required this.index,
    required this.markerIndex,
    required this.workPointList,
    required this.showWorkDetails,
  });

  @override
  State<CustomMarker> createState() => _CustomMarkerState();
}

class _CustomMarkerState extends State<CustomMarker> {
  @override
  void initState() {
    super.initState();
    widget.markerIndex.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          debugPrint("Viewing ${widget.workPointList.value[widget.index].address}");
          widget.showWorkDetails(context, widget.workPointList.value[widget.index]);
        },
        child: Image.asset(
          'assets/marker.png',
          width: 60,
          height: 60,
        ),
      ),
    );
  }
}