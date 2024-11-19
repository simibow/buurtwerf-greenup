import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:latlong2/latlong.dart';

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
  double _zoom = 5;
  final List<LatLng> _latLngList = [];
  List<Marker> _markers = [];
  final ValueNotifier<bool> _markersHasLoaded = ValueNotifier(false);

  initMarkers() async {
    setState(() {
      _markersHasLoaded.value = false;
    });
    for (var i = 0; i < widget.workPointList.value.length; i++) {
      _latLngList.add(LatLng(widget.workPointList.value[i].latitude,
          widget.workPointList.value[i].longitude));
    }
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _markers = _latLngList
          .map((point) => Marker(
                point: point,
                width: 60,
                height: 60,
                child: Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: AutoText(
                              "Address: ${widget.workPointList.value[_latLngList.indexOf(point)].address}"),
                        ));
                      },
                      child: Icon(
                        Icons.location_pin,
                        size: 60,
                        color: AppDelegate.getInstance().getColor("Dark"),
                      ),
                    ),
                  ],
                ),
              ))
          .toList();
      _markersHasLoaded.value = true;
    });
  }

  @override
  void initState() {
    initMarkers();
    widget.workPointList.addListener(() {
      // initMarkers();
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Loader(
      value: _markersHasLoaded,
      icon: Icons.map,
      page: FlutterMap(
        mapController: MapController(),
        options: MapOptions(
          initialCenter: _latLngList.first,
          initialCameraFit: _latLngList.length >= 2
              ? CameraFit.bounds(bounds: LatLngBounds.fromPoints(_latLngList))
              : null,
          initialZoom: _zoom,
          onPositionChanged: (position, hasGesture) {
            setState(() {
              _zoom = position.zoom;
            });
          },
        ),
        children: [
          TileLayer(
            minZoom: 1,
            maxZoom: 18,
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
    );

    // _markers.isNotEmpty && _latLngList.isNotEmpty
    //   ?
    //   : const Center(child: CircularProgressIndicator());
  }
}
