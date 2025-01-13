import 'package:flutter/material.dart';
import 'package:industry_project/voice_command.dart';

// Window with the choices manual input/stt etc.
class ChooseInputMethod extends StatefulWidget {
  const ChooseInputMethod({super.key});

  @override
  State<ChooseInputMethod> createState() => ChooseInputMethodState();
}

class ChooseInputMethodState extends State<ChooseInputMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Voice Input',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: const IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: null,
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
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
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  const Text(
                    'You are about to input new data',
                    style: TextStyle(fontSize: 17),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    'Choose the method',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MyVoiceCommands()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF1A863F).withOpacity(0.5),
                          elevation: 1,
                          minimumSize: Size(
                            MediaQuery.of(context).size.width * 0.7,
                            70, // For responsiveness and maintain same size of all buttons
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                18), // Set the border radius
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(18.0),
                          child: Text(
                            'Speech to text',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: ElevatedButton(
                        onPressed: (null),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF1A863F).withOpacity(0.5),
                          elevation: 1,
                          minimumSize: Size(
                            MediaQuery.of(context).size.width * 0.7,
                            70,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                18), // Set the border radius
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(18.0),
                          child: Text(
                            'Manual type in',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: ElevatedButton(
                        onPressed: (null),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF1A863F).withOpacity(0.5),
                          elevation: 1,
                          minimumSize: Size(
                            MediaQuery.of(context).size.width * 0.7,
                            70,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                18), // Set the border radius
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(18.0),
                          child: Text(
                            'AR Measurement',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        )),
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
