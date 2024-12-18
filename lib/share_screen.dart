import 'package:flutter/material.dart';
import 'plot_screen.dart';
import 'main.dart';
import 'package:share_plus/share_plus.dart';

class ShareToSocials extends StatefulWidget {
  const ShareToSocials({super.key});

  @override
  State<ShareToSocials> createState() => _ShareToSocialsState();
}

class _ShareToSocialsState extends State<ShareToSocials> {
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
                      offset: Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text('Work of the month', 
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

                      ElevatedButton(onPressed: (){},
                       
                       style: ElevatedButton.styleFrom(
                        
                        backgroundColor: darkGreen,
                       ),
                       child: Text(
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

              SizedBox(height: 20,), // Space between cards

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
                      offset: Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text('Work of the month', 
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

                      ElevatedButton(onPressed: (){},
                       
                       style: ElevatedButton.styleFrom(
                        
                        backgroundColor: darkGreen,
                       ),
                       child: Text(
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
              
              SizedBox(height: 20,), // Space between cards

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
                      offset: Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text('Work of the month', 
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

                      ElevatedButton(onPressed: (){ Share.share('Bye');}, // Find the way to share the content that we want
                       
                       style: ElevatedButton.styleFrom(
                        
                        backgroundColor: darkGreen,
                       ),
                       child: Text(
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



