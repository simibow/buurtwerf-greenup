import 'dart:async';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'main.dart';
import 'wave_animation.dart';

// The feature which allows the user to say out loud the number of tiles removed and increment the number automatically.

class MyVoiceCommands extends StatefulWidget {
  const MyVoiceCommands({super.key});

  @override
  State<MyVoiceCommands> createState() => _MyVoiceCommandsState();
}

class _MyVoiceCommandsState extends State<MyVoiceCommands> {
  late SpeechToText _speech;
  var _text =
      "Press start to begin the measurement"; // For testing include the text which will change based on input. This package doesn't allow for continous speech.
  bool _isListening =
      false; // By default, when button pressed start listening (changes the button content), starts the animation
  // bool _isRegistering = false; // False until the user indicates otherwise by pressing the button
  // List<Map<String, dynamic>> _locations = []; // List to store tile data for each location

// Tile related variables
  int _numberOfTiles = 0; // This amount will be incremented
  int _finalNumberOfTiles =
      0; // Final amount to send the data to the manual type in after

  @override
  void initState() {
    super.initState();
    _speech = SpeechToText(); // Speech will be initialized here
    requestMicrophonePermission();
  }

// Request a microphone permission in case it's denied
  Future<void> requestMicrophonePermission() async {
    var status = await Permission.microphone.status;
    if (!status.isGranted) {
      await Permission.microphone.request();
      debugPrint('Permission denied'); // Permission denied
    } else {
      debugPrint('Permission granted'); // Permission granted
    }
  }

// // Function to start the full process at each location and assign the spoken data only to that location. Helps with data separation.

//   void startCollectingPatioData() async {
//     if (_isRegistering) return;
//     print("Started collecting patio data...");

//     setState(() {
//       _isRegistering = true;
//       _numberOfTiles = 0;
//       _locations.add({'tiles': 0, 'status': 'In Progress'});
//     });
//     _listen;
//   }

// // Stop the full process - you finished at the spot and all the tile data gets assigned to that one location.
//   void stopCollectingPatioData() async {
//     if (!_isRegistering) return;
//       print("Stopped collecting patio data...");

//     setState(() {
//       _isRegistering = false;
//       _locations.last['tiles'] = _numberOfTiles;
//       _locations.last['status'] = 'Completed';
//       _speech.stop(); // Stop listening
//     });

//   }

// Function that actually listens for speech
  void _listen() async {
    if (!_isListening) {
      // Check if it's not currently listening
      bool available = await _speech.initialize();

      if (available) {
        setState(() {
          _isListening = true; // If speech is available, start listening
        });

        _speech.listen(
          onResult: (result) {
            setState(() {
              _text = result
                  .recognizedWords; // The speech is printed in the same text field
              debugPrint(result.recognizedWords);
            });

            // Check if it's a final result, meaning the user has finished speaking
            if (result.finalResult) {
              _detectNumber(result
                  .recognizedWords); // Pass the speech to the function to detect number
              _text =
                  "Press start to continue"; // Revert it back to the hint text
              _isListening = false;
            }
          },
        );
      }
    } else {
      setState(() {
        _isListening = false; // Stop listening when button is pressed again
        _text =
            "Press start to begin the measurement"; // Revert it back to the hint text
      });
      _speech.stop(); // Stop the listening session
    }
  }

// Works only if package detects integers This function uses regular expression to detect numbers from the stt, used https://api.flutter.dev/flutter/dart-core/RegExp-class.html
// which allows for checking for a match from text inputs. Issue here is that STT writes the digits in strings not integers so they need to be coded beforehand in
// an array. Strange thing is that until 10 one solution works the other one doesn't as if after 10
// the stt package converts the said numbers into integers immediately without having to use this array so there are both conditions present.
// Regular expressions have the same syntax as Javascript in Dart

  void _detectNumber(String recognizedWords) {
    // A map with key n value pairs for written numbers
    final Map<String, int> wordToDigit = {
      'zero': 0,
      'one': 1,
      'two': 2,
      'three': 3,
      'four': 4,
      'five': 5,
      'six': 6,
      'seven': 7,
      'eight': 8,
      'nine': 9,
      'ten': 10,
    };

    int detectedNumber = 0; // To store the detected number

    final RegExp numberRegex = RegExp(
        r'\d+'); // Match digits in a row, + means there can be more than one e.g. one and five = 15
    final match = numberRegex.firstMatch(recognizedWords);

    // If there is a match then parse it into an integer and print to see it
    if (match != null) {
      detectedNumber = int.parse(match.group(0)!); // Parse the first match
      debugPrint(
          'Detected number from regular expression: $detectedNumber'); // Different console logs to see which condition was executed
    }

    // If no number was detected from regular expression, check written numbers from the map
    if (detectedNumber == 0) {
      for (String word in recognizedWords.split(' ')) {
        // Check if the word (number) is present in my hardcoded map
        if (wordToDigit.containsKey(word.toLowerCase())) {
          detectedNumber = wordToDigit[word.toLowerCase()]!;

          debugPrint(
              'Detected number from array: $detectedNumber'); // Different console logs to see which condition was executed
          break; // Exit loop after finding the first match
        }
      }
    }

    // Only increment tiles if a valid number is detected
    if (detectedNumber > 0) {
      setState(() {
        _numberOfTiles +=
            detectedNumber; // Increment the number of tiles by digit given by the user
      });

      debugPrint(
          'Updated number of tiles: $_numberOfTiles'); // See the current amount
    } else {
      debugPrint(
          'No number detected in speech'); // In case of no number detected from speech nothing happens, print to know
    }
  }

// Function that stores the final value to be later retrieved in the manual type in page and resets current to 0
  void _doneWithPlot() {
    setState(() {
      _finalNumberOfTiles = _numberOfTiles; // Store it in another variable
      _numberOfTiles = 0; // Reset this one
    });

    debugPrint('Final terrace data stored: $_finalNumberOfTiles');
    debugPrint('Data reset. Ready for new collection.');
  }

// Simple UI with the speech displayed, and button to initalize it. To be replaced with regular app UI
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Stevenstraat 23',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 70),

                SizedBox(
                  //Container ensures that different amount of text doesn't resize the screen
                  height: 100,
                  child: Text(
                    _text,
                    style: const TextStyle(
                        fontSize: 28, fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center,
                  ),
                ),

                // ElevatedButton(onPressed: startCollectingPatioData,
                //   child:
                //   Text('Start at the location')),

                // ElevatedButton(onPressed: stopCollectingPatioData,
                //   child:
                //   Text('Stop at the location')),

                const SizedBox(height: 20),

                Container(
                  margin: const EdgeInsets.only(top: 10.0, bottom: 60.0),
                  child: ElevatedButton(
                    onPressed: _listen,
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(40.0),
                      elevation: 5.0,
                      backgroundColor: darkGreen,
                    ),
                    child: Text(
                      _isListening ? 'STOP' : 'START',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),

                Container(
                  height: 100,
                  alignment: Alignment.center,
                  child: SpeechVisualizer(
                      isPlaying:
                          _isListening), // The bars work only when the microphone is listening for speech
                ),

                Container(
                  alignment: Alignment
                      .centerLeft, // Align the text to the left (whole content is centered so this has to be forced this way)
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$_numberOfTiles',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        'tiles removed',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 50),

                const Text(
                  'Are you done with this plot?',
                  style: TextStyle(
                    fontSize: 20,
                  ),
                ),

                const Padding(
                  padding:
                      EdgeInsets.only(right: 25.0, left: 25.0, bottom: 25.0),
                  child: Text(
                    'WARNING! You will be redirected to the input page.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 5.0,
                        padding: const EdgeInsets.all(10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        minimumSize: const Size(100, 50)),
                    onPressed: _doneWithPlot,
                    child: const Text(
                      'FINISH',
                      style: TextStyle(
                        color: darkGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// //For testing make tile adding code
// class TileAdding extends StatefulWidget {
//   const TileAdding({super.key});

//   @override
//   State<TileAdding> createState() => _TileAddingState();
// }

// class _TileAddingState extends State<TileAdding> {

//   List<Widget> _tiles = []; // Populate this list with tiles after
//   var _tilesVisual = 0;

//   void addNew() { //Add the widget to the tree whenever pressed
//     setState(() {
//       _tiles.add(tileWidget());
//     });
//   }

//   void removeTile() {
//     setState(() { // With set state it also removes the tile from the UI not just list
//       if (_tiles.isNotEmpty) {
//         _tiles.removeLast();
//       }
//       else {
//         print('Add sth to the list'); //If the list is empty do nothing and print message
//       }
//       }
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Buurtwerf app')
//       ),
//       body: SingleChildScrollView(
//         child: Center(
//           child: Padding(padding: const EdgeInsets.all(16.0),
//           child: Column(

//             children: [
//               Text('Tile incrementing',
//                 textAlign: TextAlign.center,),

//               ElevatedButton(onPressed: addNew,
//               child:
//                 Text('Add new')),

//               ElevatedButton(onPressed: removeTile,
//               child:
//                 Text('Remove tile')),

//               Text('Amount of tiles ${{_tiles.length}}'),

//               Column(
//                   children: _tiles, // Basically display the list which technically appends widget everytime u press button so it's visible in the UI
//               ),
//             ],
//           ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class tileWidget extends StatelessWidget {
//   const tileWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.red,
//       width: 50,
//       height: 50,
//       margin: EdgeInsets.symmetric(vertical: 5.0),
//     );
//   }
// }
