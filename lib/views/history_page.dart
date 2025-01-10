import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:intl/intl.dart';

class HistoryPage extends StatefulWidget {

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  double _sliderValue = 0;
  final List<Map<String, dynamic>> addresses = [ // hardcode a few addresses to display on the map
    {'lat': 51.42378, 'lon': 5.45261, 'date': DateTime(2024, 9, 12)},
    {'lat': 51.42478, 'lon': 5.45361, 'date': DateTime(2024, 10, 10)},
    {'lat': 51.42578, 'lon': 5.45461, 'date': DateTime(2024, 11, 15)},
    {'lat': 51.42678, 'lon': 5.45561, 'date': DateTime(2024, 12, 20)},
  ]; 
  DateTime _selectedDate = DateTime.now(); // the date that filters the map
  //print('selected date is $_selectedDate');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History', 
          style: TextStyle(fontWeight: FontWeight.w600),
        )
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(51.42378, 5.45261), // Center of Bennekel
                initialZoom: 15.0, // Zoom level
                maxZoom: 18.0, 
                minZoom: 12.0, 
                interactionOptions: InteractionOptions(
                  flags: InteractiveFlag.all & ~InteractiveFlag.rotate // disable map rotation
                )
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', // OSM tiles
                  subdomains: ['a', 'b', 'c'], // Subdomains for tile servers
                ),
              ],
            ),
          ),
          Positioned(
            top: -10,
            left: 5,
            child: Container(
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1.0)
              ),
              child: Text(
                '${DateFormat.yMMMMd('en_US').format(_selectedDate)}', // format example: July 10, 1996
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ), 
          Text(_sliderValue.toString()),
          Slider(
            value: _sliderValue, 
            activeColor: Colors.green,
            onChanged: (value) {
              setState(() {
                _sliderValue = value;
              });
            }
          )
        ],
      )
    );
  }
}