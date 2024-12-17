import 'package:flutter/material.dart';
import 'main.dart';
import 'dart:async';

// This is the UI of the plot with the info like tiles, greened area and plant details.
class PlotSpecificData extends StatefulWidget {
  const PlotSpecificData({super.key});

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
        title: const Text('Stevenstraat 1',
          style: TextStyle(
            fontWeight: FontWeight.bold),),
          centerTitle: true,
          backgroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: (){
            Navigator.pop(context);
          }, 
        ),
        actions: [
          Ink( 
            decoration: ShapeDecoration(shape: CircleBorder(),
            color: Color(0xFF65A97A)),
            child: IconButton(
              onPressed: (null), 
              icon: const Icon(Icons.edit, color: Colors.white,size: 20,), 
             ),
          ),
        ],
      ),
      
      body: SingleChildScrollView(
        child: Container(
          height:MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          
          decoration: BoxDecoration(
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
                  child: Container( //Image gallery
                    child: Image.asset(selectedImage) // By default the first one from the list above
                  ),
                ),
                
                SizedBox(height: 10,),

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
                            borderRadius: BorderRadius.circular(8.0),
                            image: DecorationImage(
                              image: AssetImage(imagePaths[index]),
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
                  padding: const EdgeInsets.only(top:15.0, bottom: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text('Number of tiles removed',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    ),),
                  
                    Text('30',
                    style: TextStyle(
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
                      Text('Area greened up',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20
                        ),),
                  
                    Text('2m\u00b2',
                      style: TextStyle(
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
                      Text('Done',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                      ),),
                  
                    Text('30/11/2023',
                      style: TextStyle(
                        fontSize: 20
                      ),),
                    ],
                    ),
                  ),

                Center(
                  child: 
                    Text('🌱 Plants information',
                    style: TextStyle(fontSize: 20),),
                  )
        
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
