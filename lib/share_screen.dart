import 'package:flutter/material.dart';
import 'main.dart';
import 'dart:async';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

// This page allows the user to share certain data onto different social media channels/messages etc.
class ShareToSocials extends StatefulWidget {
  const ShareToSocials({super.key});

  @override
  State<ShareToSocials> createState() => _ShareToSocialsState();
}
class _ShareToSocialsState extends State<ShareToSocials> {
 // When clicked, the passed data gets shared through the device's sharing system
  Future<void> _shareContent(String imagePath) async {
  
      // Get the app's temporary directory, otherwise it is not possible to upload image
      final directory = await getTemporaryDirectory();

      // Load the asset from the app's bundle
      final ByteData data = await rootBundle.load(imagePath);
      final List<int> bytes = data.buffer.asUint8List();

      // Write the bytes to a file in the temporary directory
      // assets are read-only and cannot be shared directly from the asset bundle
      final File file = File('${directory.path}/${imagePath.split('/').last}'); // Dynamically extract the file name
      await file.writeAsBytes(bytes);

      // Share the file
      final result = await Share.shareXFiles([XFile(file.path)], text: 'Check this out'); // Test whether the text is shareable too
  }

   @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share on socials',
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
        
      ),
      
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          
          decoration: BoxDecoration(
            gradient: const LinearGradient(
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
          
              Container( // Containers with different data that is to be shared
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: darkGreen.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      spreadRadius: 3,
                      blurRadius: 3,
                      offset: const Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Text('Work of the month', 
                        textAlign: TextAlign.left,
                        style: 
                          TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 20
                            
                          ),),

                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image.asset('assets/tile.png'),
                      ),

                      ElevatedButton(onPressed: (){
                        _shareContent('assets/tile.png'); // Pass which data should be shared 
                      },
                       
                       style: ElevatedButton.styleFrom(
                        
                        backgroundColor: darkGreen,
                       ),
                       child: const Text(
                        'SHARE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                       ),
                      )
                  
                            
                    ],
                  ),
                ),
              ), 

              const SizedBox(height: 20,), // Space between cards

              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: darkGreen.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      spreadRadius: 3,
                      blurRadius: 3,
                      offset: const Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Text('Work of the year', 
                        textAlign: TextAlign.left,
                        style: 
                          TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 20
                            
                          ),),

                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image.asset('assets/tile.png'),
                      ),

                      ElevatedButton(onPressed: (){
                        _shareContent('assets/tile.png'); // Pass which data should be shared 
                      } ,
                       
                       style: ElevatedButton.styleFrom(
                        
                        backgroundColor: darkGreen,
                       ),
                       child: const Text(
                        'SHARE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                       ),
                      )
                  
                            
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20,), // Space between cards

              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: darkGreen.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      spreadRadius: 3,
                      blurRadius: 3,
                      offset: const Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Text('Work of the month', 
                        textAlign: TextAlign.left,
                        style: 
                           TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 20
                            
                          ),),

                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image.asset('assets/flower1.png'),
                      ),

                      ElevatedButton(onPressed: (){ 
                        _shareContent('assets/flower1.png'); // Pass which data should be shared 
                      }, // Find the way to share the content that we want
                       
                       style: ElevatedButton.styleFrom(
                        
                        backgroundColor: darkGreen,
                       ),
                       child: const Text(
                        'SHARE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                       ),
                      )
                  
                            
                    ],
                  ),
                ),
              )
            ],
          
          ),
        )
      )
    ));
  }
}



