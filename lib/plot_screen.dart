import 'package:flutter/material.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:industry_project/share_screen.dart';

import 'main.dart';

// This is the UI of the plot with the info like tiles, greened area and plant details.
class PlotSpecificData extends StatefulWidget {
  final WorkDto work;
  const PlotSpecificData({super.key, required this.work});

  @override
  State<PlotSpecificData> createState() => _PlotSpecificDataState();
}

class _PlotSpecificDataState extends State<PlotSpecificData> {
  // List of image paths for the gallery
  final List<String> imagePaths = [
    'assets/50161.jpg',
    'assets/50164.jpg',
    'assets/50166.jpg',
    'assets/50168.jpg',
  ];

  // Variable to hold the currently displayed main image
  late String selectedImage;

  @override
  void initState() {
    super.initState();
    selectedImage = imagePaths[0]; // Set the initial main image
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.work.address,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
                        _showImageDialog(context,
                            selectedImage); // Show the enlarged image in the dialog
                      },
                      child: Image.asset(
                          selectedImage) // By default the first one from the list above

                      ),
                ),

                const SizedBox(
                  height: 10,
                ),

                SizedBox(
                    height: 70, // Fixed height for the small images
                    child: ListView.builder(
                        scrollDirection: Axis
                            .horizontal, // Make it scroll in case there are more images
                        itemCount: imagePaths.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedImage = imagePaths[
                                      index]; // Change main image and populate the main image with it
                                });
                              },
                              child: Container(
                                  margin: const EdgeInsets.only(right: 5.0),
                                  width: 80, // Thumbnail width
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: selectedImage == imagePaths[index]
                                          ? darkGreen.withOpacity(0.6)
                                          : Colors
                                              .transparent, //Add border to selected image, all others have border transparent
                                      width: 3,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: DecorationImage(
                                      image: AssetImage(imagePaths[index]),
                                      fit: BoxFit.cover,
                                    ),
                                  )));
                        })),

                const Divider(
                  height: 20,
                  thickness: 1,
                  color: Colors.grey,
                ),

// Data needs to be later populated with the database data or the manual input data
                Padding(
                  padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Number of tiles removed',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Text(
                        widget.work.numberOfTiles.toString(),
                        style: const TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Area greened up',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Text(
                        '${widget.work.numberOfTiles * 0.09}m\u00b2',
                        style: const TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Done',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Text(
                        "${widget.work.date.year}/${widget.work.date.month}/${widget.work.date.day}",
                        style: const TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),

                const Center(
                  child: Text(
                    '🌱 Plants information',
                    style: TextStyle(fontSize: 20),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

// Row with plant information
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 15.0),
                        child: Container(
                          // Single card with plant information
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A863F).withOpacity(0.5),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 4,
                                  blurRadius: 5,
                                  offset: const Offset(0, 7))
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: DefaultTextStyle(
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize:
                                      12), // Automatically assigns same styling to all children

                              child: Column(
                                children: [
                                  const Text(
                                    'Annual',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Image.asset(
                                    'assets/flower1.png',
                                    width: 150,
                                    height: 150,
                                  ),
                                  const Text(
                                    'Nasturium',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(bottom: 9.0),
                                    child: Text(
                                      'Tropaeloum',
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(bottom: 9.0),
                                    child: Text('💨 Air purifying'),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(bottom: 9.0),
                                    child: Text('🐝Attracts bees'),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 15.0),
                        child: Container(
                          // Single card with plant information
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A863F).withOpacity(0.5),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 4,
                                  blurRadius: 5,
                                  offset: const Offset(0, 7))
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: DefaultTextStyle(
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize:
                                      12), // Automatically assigns same styling to all children

                              child: Column(
                                children: [
                                  const Text(
                                    'Annual',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Image.asset(
                                    'assets/flower1.png',
                                    width: 150,
                                    height: 150,
                                  ),
                                  const Text(
                                    'Nasturium',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(bottom: 9.0),
                                    child: Text(
                                      'Tropaeloum',
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(bottom: 9.0),
                                    child: Text('💨 Air purifying'),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(bottom: 9.0),
                                    child: Text('🐝Attracts bees'),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ShareToSocials()),
                        );
                      },
                      child: const Text('Open share page')),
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
