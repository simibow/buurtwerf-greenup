import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:latlong2/latlong.dart';
//import 'package:industry_project/components/reusable_map.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:industry_project/plot_screen.dart';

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
  double _zoom = 16;
  final List<LatLng> _latLngList = [];
  List<Marker> _markers = [];
  final ValueNotifier<bool> _markersHasLoaded = ValueNotifier(false);
  final ValueNotifier<int> _markerIndex = ValueNotifier(0);

  // initMarkers() async {
  //   setState(() {
  //     _markersHasLoaded.value = false;
  //   });
  //   for (var i = 0; i < widget.workPointList.value.length; i++) {
  //     _latLngList.add(LatLng(widget.workPointList.value[i].latitude,
  //         widget.workPointList.value[i].longitude));
  //   }
  //   await Future.delayed(const Duration(seconds: 1));
  //   // setState(() {
  //   _markers = _latLngList
  //       .map((point) => Marker(
  //             point: point,
  //             width: 100,
  //             height: 180,
  //             alignment: Alignment.topCenter,
  //             child: CustomMarker(
  //               index: _latLngList.indexOf(point),
  //               markerIndex: _markerIndex,
  //               workPointList: widget.workPointList,
  //             ),
  //           ))
  //       .toList();
  //   _markersHasLoaded.value = true;
  //   setState(() {});
  //   // });
  // }

  initMarkers() async {
    setState(() {
      _markersHasLoaded.value = false;
    });
    try {
      for (var i = 0; i < widget.workPointList.value.length; i++) {
        _latLngList.add(LatLng(widget.workPointList.value[i].latitude, widget.workPointList.value[i].longitude));
      }
      debugPrint("Markers Loaded: $_latLngList");
    } catch (e) {
      debugPrint("Error loading markers: $e");
    }

    // Create markers
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _markers = _latLngList
          .map((point) => Marker(
                point: point,
                width: 100,
                height: 180,
                alignment: Alignment.topCenter,
                child: CustomMarker(
                  index: _latLngList.indexOf(point),
                  markerIndex: _markerIndex,
                  workPointList: widget.workPointList,
                ),
              ))
          .toList();
      _markersHasLoaded.value = true;
    });

    // _markers = _latLngList.map((point) {
    //   return Marker(
    //     point: point,
    //     width: 60,
    //     height: 60,
    //     alignment: Alignment.topCenter,
    //     child: CustomMarker(
    //       index: _latLngList.indexOf(point),
    //       markerIndex: _markerIndex,
    //       workPointList: widget.workPointList,
    //       //showWorkDetails: _showWorkDetails,
    //     ),
    //   );
    // }).toList();

    // _markersHasLoaded.value = true;
    // setState(() {});
  }

  @override
  void initState() {
    super.initState();
    initMarkers();
    widget.workPointList.addListener(() {
      //initMarkers(); // Reinitialize markers when the workPointList changes
      setState(() {});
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
      // page: CustomMap(
      //   markers: _markers,
      //   initialCenter: _latLngList.isNotEmpty ? _latLngList.first : const LatLng(0, 0),
      //   initialZoom: _zoom,
      // ),
      page: FlutterMap(
        mapController: MapController(),
        options: MapOptions(
          initialCenter: _latLngList.isNotEmpty ? _latLngList.first : const LatLng(0, 0),
          initialZoom: _zoom,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all & ~InteractiveFlag.rotate), // disable map rotation
          onPositionChanged: (position, hasGesture) {
            setState(() {
              _zoom = position.zoom!;
            });
          },
        ),
        children: [
          TileLayer(
            minZoom: 12,
            maxZoom: 18,
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.fontys.buurtwerf',
          ),
          if (_markers.isNotEmpty) MarkerLayer(markers: _markers),
        ],
      ),
    );
  }

  // ignore: unused_element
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
  //final void Function(BuildContext, WorkDto) showWorkDetails;

  const CustomMarker({
    super.key,
    required this.index,
    required this.markerIndex,
    required this.workPointList,
    //required this.showWorkDetails,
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
    // return Center(
    //   child: GestureDetector(
    //     onTap: () {
    //       debugPrint("Viewing ${widget.workPointList.value[widget.index].address}");
    //       widget.showWorkDetails(context, widget.workPointList.value[widget.index]);
    //     },
    //     child: Image.asset(
    //       'assets/marker.png',
    //       width: 60,
    //       height: 60,
    return Stack(
      children: [
        Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                widget.index == widget.markerIndex.value
                    ? widget.markerIndex.value = -1
                    : widget.markerIndex.value = widget.markerIndex.value;
              },
              child: RoundedContainer(
                color: widget.markerIndex.value == widget.index
                    ? AppDelegate.getInstance().getColor("AppBar")
                    : Colors.transparent,
                height: 150,
                width: 100,
                padding: 2,
                radius: 16,
                child: widget.markerIndex.value == widget.index
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 100,
                            child: AutoText(
                              widget.workPointList.value[widget.index].address,
                              fontSize: 10,
                              fontFamily: 'Travelling',
                              fontWeight: FontWeight.bold,
                              textColor: Colors.black,
                              maxLines: 1,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 11.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AutoText(
                                  "Tiles: ${widget.workPointList.value[widget.index].numberOfTiles.toString()}",
                                  fontSize: 10,
                                  fontFamily: 'Travelling',
                                  textColor: Colors.black,
                                  maxLines: 1,
                                ),
                                AutoText(
                                  "Area: ${(widget.workPointList.value[widget.index].area).toString()} m²",
                                  fontSize: 10,
                                  fontFamily: 'Travelling',
                                  textColor: Colors.black,
                                ),
                              ],
                            ),
                          ),
                          Center(
                            child: Image.network(
                              "https://cloud.funda.nl/valentina_media/195/716/017_360x240.jpg",
                              height: 48,
                            ),
                          ),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Viewing ${widget.workPointList.value[widget.index].address}");
                                
                              },
                              // child: RoundedContainer(
                              //   color:
                              //       AppDelegate.getInstance().getColor("Dark"),
                              //   width: 76,
                              //   padding: 0,
                              //   height: 20,
                              //   radius: 14,
                              //   child: const Center(
                              //     child: AutoText(
                              //       "View",
                              //       fontSize: 9,
                              //       fontFamily: 'Travelling',
                              //       textColor: Colors.white,
                              //     ),
                              //   ),
                              // ),
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: AppDelegate.getInstance().getColor("Dark"), // Background color
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14), // Rounded corners
                                  ),
                                  //fixedSize: const Size(90, 5),
                                  //maximumSize: const Size(85, 7),
                                  //adding: const EdgeInsets.all(5.0), // No padding
                                  minimumSize: const Size(76, 10), // Fixed size
                                ),
                                onPressed: () {
                                  // Navigate to the specific page and pass the workDto
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PlotSpecificData(workDto: widget.workPointList.value[widget.index]),
                                    ),
                                  );
                                },
                                child: const Center(
                                  child: AutoText(
                                    "View",
                                    fontSize: 9,
                                    fontFamily: 'Travelling',
                                    textColor: Colors.white,
                                  ),
                                ),
                              )
                            ),
                          ),
                        ],
                      )
                    : Container(),
              ),
            ),
            GestureDetector(
              onTap: () {
                // ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                //   content: AutoText(
                //     "Address: ${widget.workPointList.value[widget.index].address}",
                //     textColor: Colors.white,
                //   ),
                // ));
                setState(() {
                  widget.markerIndex.value = widget.index;
                });
              },
              child: Image.asset(
                "assets/images/loc.png",
                height: 48,
              ),
            ),
          ],
        ),
      ]
    );
  }
}