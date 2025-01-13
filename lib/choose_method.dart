import 'package:buurtwerf_project/voice_command.dart';
import 'package:flutter/material.dart';

// Window with the choices manual input/stt etc.
class chooseInputMethod extends StatefulWidget {
  const chooseInputMethod({super.key});

  @override
  State<chooseInputMethod> createState() => chooseInputMethodState();
}

class chooseInputMethodState extends State<chooseInputMethod> {
    @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Input',
          style: TextStyle(
            fontWeight: FontWeight.bold),),
          centerTitle: true,
          backgroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: null, 
        ),
      ),
      
      body: SingleChildScrollView(
        child: Container(
          height:MediaQuery.of(context).size.height,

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
            child: Center(
              child: Column(
                children: [

                  SizedBox(height: 30),

                  Text('You are about to input new data',
                  style: TextStyle(
                    fontSize: 17
                  ),),

                  SizedBox(height: 20,),

                  Text('Choose the method',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),),

                  SizedBox(height: 80,),
              
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: ElevatedButton(onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MyVoiceCommands()),
                      );
                    }, 
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Text(
                        'Speech to text',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                        ),),
                    ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1A863F).withOpacity(0.5),
                        elevation: 1,
                        minimumSize: Size(
                          MediaQuery.of(context).size.width * 0.7, 70, // For responsiveness and maintain same size of all buttons
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18), // Set the border radius
                        ),
                      )
                    ),
                  ),
              
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: ElevatedButton(onPressed: (null),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Text(
                        'Manual type in',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                        ),
                      ),
                    ),
                       style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1A863F).withOpacity(0.5),
                        elevation: 1,
                        minimumSize: Size(
                          MediaQuery.of(context).size.width * 0.7, 70,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18), // Set the border radius
                        ),
                      )
                    ),
                  ),
              
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: ElevatedButton(onPressed: (null), 
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Text(
                        'AR Measurement',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                        ),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1A863F).withOpacity(0.5),
                        elevation: 1,
                        minimumSize: Size(
                          MediaQuery.of(context).size.width * 0.7, 70,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18), // Set the border radius
                        ),
                      )
                    ),
                  ),

                  
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
