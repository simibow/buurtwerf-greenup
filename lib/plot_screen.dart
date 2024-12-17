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

                Container( //Image gallery
                  child: Image.asset('assets/50161.jpg',)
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
