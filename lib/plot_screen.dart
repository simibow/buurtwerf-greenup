import 'package:flutter/material.dart';
//import 'package:industry_project/dto/work_dto.dart';
//import 'package:industry_project/share_screen.dart';

import 'main.dart';
import 'dto/work_dto.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// This is the UI of the plot with the info like tiles, greened area and plant details.
class PlotSpecificData extends StatefulWidget {
  final WorkDto workDto;

  // Constructor to accept the WorkDto
  const PlotSpecificData({super.key, required this.workDto});

  @override
  State<PlotSpecificData> createState() => _PlotSpecificDataState();
}

class _PlotSpecificDataState extends State<PlotSpecificData> {

  // List of image paths for the gallery
  late final List<String> imagePaths;
  Map<String, dynamic> plantData = {}; // map to store the plant data from Firebase
  bool isPlantDataLoading = true; // flag to track when the database's data has been fetched

  // Variable to hold the currently displayed main image
  late String selectedImage;

  // Get information about the plants from Firebase
  Future<void> _fetchPlantData() async {
    Map<String, dynamic> fetchedData = {};

    try {
      for (var plant in widget.workDto.plants) {
        DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('plants').doc(plant).get();

        fetchedData[plant] = snapshot.data();
      }
    } catch (e) {
      debugPrint('Error fetching plant data: $e');
    }

    setState(() {
      plantData = fetchedData; // update the data
      isPlantDataLoading = false; // data has been loaded
    });
  }

  @override
  void initState() {
    super.initState();
    imagePaths = widget.workDto.images; // fetch the images for the corresponding work
    _fetchPlantData(); // fetch plant data on page init
    selectedImage = imagePaths[0]; // Set the initial main image
  }

  @override
  Widget build(BuildContext context) {

    if (isPlantDataLoading) { // Show loading circle when plant data is being fetched
      return const Center(child: CircularProgressIndicator());
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workDto.address,
          style: const TextStyle(
            fontWeight: FontWeight.bold),),
          centerTitle: true,
          backgroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Ink(
            decoration: const ShapeDecoration(
                shape: CircleBorder(), color: Color(0xFF65A97A)),
            child: const IconButton(
              onPressed: (null),
              icon: Icon(
                Icons.edit,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFFCFFFD), // Light greenish-white
                Color(0xFF9EBFA3), // Green
              ],
              begin: Alignment.topCenter, // Gradient starts at the top
              end: Alignment.bottomCenter, // Gradient ends at the bottom
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.zero,
                  child: GestureDetector(
                    onTap: () {
                      _showImageDialog(context, selectedImage); // Show the enlarged image in the dialog
                    },
                    child: Container( // the enlarged hero photo
                      width: double.infinity,  
                      height: 250,             
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        image: DecorationImage(
                          image: NetworkImage(selectedImage),  
                          fit: BoxFit.cover,  
                        ),
                      ),
                    ),
                    
                  ),
                ),
                const SizedBox(height: 10,),
                

                SizedBox(
                  height: 70, // Fixed height for the small images
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal, // Make it scroll in case there are more images
                    itemCount: imagePaths.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedImage = imagePaths[index]; // Change main image and populate the main image with it
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 5.0),
                          width: 80, // Thumbnail width
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: selectedImage == imagePaths[index] ? darkGreen.withOpacity(0.6) : Colors.transparent, //Add border to selected image, all others have border transparent
                              width: 3,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                            image: DecorationImage(
                              image: NetworkImage(imagePaths[index]),
                              fit: BoxFit.cover,
                            ),
                          )
                          )
                        );
                      }
                    )
                  ),

                const Divider(
                  height: 20,
                  thickness: 1,
                  color: Colors.grey,
                ),


                Padding(
                  padding:  const EdgeInsets.only(top:15.0, bottom: 15.0),
                  child:  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const Text('Number of tiles removed',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    ),),
                  
                    Text(widget.workDto.numberOfTiles.toString(),
                    style: const TextStyle(
                      fontSize: 20
                    ),),
                  ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top:15.0, bottom:15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Area greened up',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20
                        ),),
                  
                    Text('${widget.workDto.area.toString()}m\u00b2',
                      style: const TextStyle(
                        fontSize: 20
                      ),),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Done on',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                      ),),
                  
                    Text(DateFormat.yMMMMd('en_US').format(DateTime.fromMillisecondsSinceEpoch(widget.workDto.time)),
                      style: const TextStyle(
                        fontSize: 20
                      ),),
                    ],
                    ),
                ),

                const SizedBox(height: 20),

                const Center(
                  child: 
                    Text('🌱 Plants information',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    ),),
                ),

                const SizedBox(height: 20,),

                // Row with plant information 
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                  
                    children: 
                      // Iterate over each plant in the plants list
                      widget.workDto.plants.map((plant) {
                        final data = plantData[plant] as Map<String, dynamic>;
                        return Padding(
                          padding: const EdgeInsets.only(right: 15.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A863F).withOpacity(0.5),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 4,
                                  blurRadius: 5,
                                  offset: const Offset(0, 7),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: DefaultTextStyle(
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                                child: Column(
                                  children: [
                                    Text(data['type'] ?? 'Unknown Type', 
                                      style: const TextStyle(fontSize: 15),
                                    ),
                                    Image.network(data['image'], width: 150, height: 150),
                                    Text(
                                      data['name'] ?? 'Unknown',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 9.0),
                                      child: Text(data['latin_name'] ?? 'Latin Name'),
                                    ),
                                    if (data['air_purifying'] == true)
                                      const Padding(
                                        padding: EdgeInsets.only(bottom: 9.0),
                                        child: Text('💨 Air purifying'),
                                      ),
                                    if (data['bee_friendly'] == true)
                                      const Padding(
                                        padding: EdgeInsets.only(bottom: 9.0),
                                        child: Text('🐝 Attracts bees'),
                                      ),
                                    if (data['edible'] == true)
                                      const Padding(
                                        padding: EdgeInsets.only(bottom: 9.0),
                                        child: Text('🍴 Edible'),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(), 
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Opens the picture to enlarge it in a dialog window
void _showImageDialog(BuildContext context, String selectedImage) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.zero, // Makes the dialog fullscreen
        child: GestureDetector(
          onVerticalDragUpdate: (details) {
            if (details.primaryDelta! > 10) {
              // Detect downward scroll
              Navigator.pop(context); // Close the dialog
            }
          },
          child: Stack(
            children: [
              Container(
                color: Colors.black,
                child: Center(
                  child: Image.asset(
                    selectedImage,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(
                        context); //Close the dialog also with the button
                  },
                  icon: const Icon(Icons.close_outlined),
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
