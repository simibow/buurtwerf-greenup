import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart'; // using ver ^27.2.5 because the newer ones depend on the newest flutter version
import 'package:intl/intl.dart'; // using ver ^0.19.0, since the slider package depends on it
import 'package:cloud_firestore/cloud_firestore.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});


  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  // double _sliderValue = 0;

  bool isLoading = true; // flag to indicate that the data is being fetched

  List<Map<String, dynamic>> addresses = []; // init the addresses list
  late List<int> fixedMonthStartDates = []; // init the list with all the months labels displayed on the slider

  // Get the plots info from Firebase
  Future<void> getAllPlots() async {
    // get all the plot documents
    final QuerySnapshot allPlotsSnapshot = await FirebaseFirestore.instance.collection('plots').get();

    // extract the needed fields (lat, lon, time) from each document
    addresses = allPlotsSnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return {
        'lat': data['lat'],
        'lon': data['lon'],
        'date': DateTime.fromMillisecondsSinceEpoch(data['time'])
      };
    }).toList();

    setState(() {
      isLoading = false; // Data loading is complete
    });
  }
  
  // final List<int> fixedMonthStartDates = [
  //   DateTime(2024, 9, 1).millisecondsSinceEpoch,  // Start of September
  //   DateTime(2024, 10, 1).millisecondsSinceEpoch, // Start of October
  //   DateTime(2024, 11, 1).millisecondsSinceEpoch, // Start of November
  //   DateTime(2024, 12, 1).millisecondsSinceEpoch, // Start of December
  //   DateTime(2025, 1, 1).millisecondsSinceEpoch,  // Start of January
  //   DateTime(2025, 2, 1).millisecondsSinceEpoch,  // Start of February
  // ];
  

  // Generate a list with tdates that are the 1st of each month, displayed on the slider
  // Required for the slider to generate labels at or around the start of each month
  List<int> generateMonthStartDates() {
    final today = DateTime.now();

    // Calculate the first date (1st of the month, 4 months ago)
    // If a year boundary is crossed, Dart automatically adjusts the year
    final firstDate = DateTime(today.year, today.month - 4, 1);

    // Calculate the last date (1st of the next month)
    final lastDate = DateTime(today.year, today.month + 1, 1);

    // Generate the list of month start dates
    // Start from the firstDate and increment by one month at a time
    List<int> monthStartDates = [];
    for (DateTime date = firstDate;
        date.isBefore(lastDate) || date.isAtSameMomentAs(lastDate);
        date = DateTime(date.year, date.month + 1, 1)) {
      monthStartDates.add(date.millisecondsSinceEpoch);
    }

    return monthStartDates;
  }

  DateTime _selectedDate = DateTime.now(); // the date that filters the map; init as today's date
 
  // List<Map<String, dynamic>> get filteredAddresses { // Filter the addresses based on the selected date
  //   print('Addresses: $addresses');
  //   return addresses
  //     .where((address) => address['date'].isBefore(_selectedDate) || 
  //       address['date'].isAtSameMomentAs(_selectedDate)).toList();
  // }

  //remove this
  // void test() {
  //   print('september 15 is ${DateTime(2024, 9, 15).millisecondsSinceEpoch}'); // 1726347600000
  //   print('october 10 is ${DateTime(2024, 10, 10).millisecondsSinceEpoch}'); // 1728507600000
  //   print('november 6 is ${DateTime(2024, 11, 6).millisecondsSinceEpoch}'); // 1730844000000
  //   print('december 15 is ${DateTime(2024, 12, 15).millisecondsSinceEpoch}'); // 1734213600000
  //   print('december 17 is ${DateTime(2024, 12, 17).millisecondsSinceEpoch}'); // 1734386400000
  // }

  @override
  void initState() {
    super.initState();
    getAllPlots();
    fixedMonthStartDates = generateMonthStartDates(); // generate the list with the start of every month
    //test(); //remove this
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Garden Plots')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final filteredAddresses = addresses.where((address) {
      return address['date'].isBefore(_selectedDate) ||
          address['date'].isAtSameMomentAs(_selectedDate);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('History', 
          style: TextStyle(fontWeight: FontWeight.w600),
        )
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  options: const MapOptions(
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
                      urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', // OSM tiles
                      userAgentPackageName: 'com.example.your_app',
                    ),
                    MarkerLayer(
                      markers: filteredAddresses.map((address) {
                        return Marker(
                          point: LatLng(address['lat'], address['lon']),
                          width: 31,
                          height: 52,
                          child: GestureDetector(
                            onTap: () {
                              // Handle marker tap
                              // If needed, open overlay and navigate to individual plot page
                              debugPrint('Tapped on marker at ${address['lat']}, ${address['lon']}');
                            },
                            child: Image.asset(
                              'assets/images/marker.png', 
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                Positioned( // The date that filters the map, displayed in a white box
                  bottom: 5,
                  left: 5,
                  child: Container(
                    padding: const EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.0),
                      color: Colors.white
                    ),
                    child: Text(
                      DateFormat.yMMMMd('en_US').format(_selectedDate), // format example: July 10, 1996
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ), 
              ],
            )
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Column(
              children: [
                // Text(_sliderValue.toString()),
                // Slider(
                //   value: _selectedDate.millisecondsSinceEpoch.toDouble(), 
                //   min: DateTime(2024, 9, 1).millisecondsSinceEpoch.toDouble(), // change this to 4 months before the current month
                //   max: DateTime(2025, 1, 28).millisecondsSinceEpoch.toDouble(), // change this to the closest to the current date
                //   divisions: 15, // change this based on the current date 
                //   activeColor: Colors.green,
                //   label: DateFormat('MMM yyyy').format(_selectedDate),
                //   onChanged: (value) {
                //     setState(() {
                //       _sliderValue = value;
                //       _selectedDate = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                //     });
                //   }
                // ),
                SfSlider(
                  value: _selectedDate.millisecondsSinceEpoch.toDouble(),
                  min: fixedMonthStartDates.first.toDouble(), 
                  max: fixedMonthStartDates.last.toDouble(), 
                  interval: const Duration(days: 30).inMilliseconds.toDouble(),
                  minorTicksPerInterval: 2,
                  showTicks: true,
                  showLabels: true,
                  labelPlacement: LabelPlacement.onTicks,
                  activeColor: const Color.fromRGBO(1, 87, 21, 1.0), // color of the filled bar
                  // dateFormat: DateFormat.MMM(), //MMMd
                  // dateIntervalType: DateIntervalType.months, 
                  labelFormatterCallback: (value, label) {
                    debugPrint('value is $value and label is $label');
                    final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                    debugPrint("Tick Value: $value (${DateFormat.yMMMd().format(date)})");
                    debugPrint("Is Tick in Fixed Dates? ${fixedMonthStartDates.contains(value.toInt())}");
                    // Check if it's the first day of the month
                    if (date.day == 1) {
                      final formattedLabel = DateFormat.MMM().format(date);
                      debugPrint("Label for this tick (1st of the month): $formattedLabel");
                      return formattedLabel; // Return month abbreviation (e.g. Jan, Feb)
                    }
                    // Check if it's around the start of a month
                    if (date.day == 2 || date.day == 28 || date.day == 29 || date.day == 30 || date.day == 31) {
                      // Find the nearest start of the month
                      final closestStartOfMonth = fixedMonthStartDates
                        .map((timestamp) => DateTime.fromMillisecondsSinceEpoch(timestamp))
                        .reduce((a, b) =>
                          (date.difference(a).abs() < date.difference(b).abs()) ? a : b);
      
                      // Format the label based on the closest month's start
                      final formattedLabel = DateFormat.MMM().format(closestStartOfMonth);
                      debugPrint("Label for this tick (near month boundary): $formattedLabel");
                      return formattedLabel;
                    }
                    debugPrint("No label for this tick");
                    return ''; // Return an empty string for other ticks
                  },
                  onChanged: (value) {
                    setState(() {
                      _selectedDate = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                      debugPrint("Slider Value Changed: $value (${DateFormat.yMMMd().format(_selectedDate)})");
                      // Round the value to the nearest two-week mark
                      // int twoWeeksInMs = Duration(days: 14).inMilliseconds;
                      // int roundedValue = ((value ~/ twoWeeksInMs) * twoWeeksInMs);
                      // _selectedDate = DateTime.fromMillisecondsSinceEpoch(roundedValue);
                    });
                  },
                )
              ],
            ),
          ),
        ],
      )
    );
  }
}