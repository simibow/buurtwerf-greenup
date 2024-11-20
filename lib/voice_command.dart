import 'package:flutter/material.dart';
import 'main.dart';
import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';

// The feature which allows the user to say out loud the number of tiles removed and increment the number automatically.

class MyVoiceCommands extends StatefulWidget {
  const MyVoiceCommands({super.key});

  @override
  State<MyVoiceCommands> createState() => _MyVoiceCommandsState();
}

class _MyVoiceCommandsState extends State<MyVoiceCommands> {

  late SpeechToText _speech;
  var _text = "Press the button to start listening"; // For testing include the text which will change based on input. This package doesn't allow for continous speech.
  bool _isListening = false; // By default, when button pressed start listening (changes the button content)

// Tile related variables 
  int _numberOfTiles = 0; // This amount will be incremented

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
      print('Permission denied'); // Permission denied
    }
    else {
      print('Permission granted'); // Permission granted
    }
  }

// Function that actually listens for speech
  void _listen() async {
    if (!_isListening) {   // Check if it's not currently listening
      bool available = await _speech.initialize();

      if (available) {
        setState(() {
          _isListening = true; // If speech is available, start listening
        });

        _speech.listen(
          onResult: (result) {
            setState(() {
              _text = result.recognizedWords; // The speech is printed in the same text field
              print(result.recognizedWords); 
            });

            // Check if it's a final result, meaning the user has finished speaking
            if (result.finalResult) {
              _detectNumber(result.recognizedWords); // Pass the speech to the function to detect number
              _text = "Press the button to start speaking"; // Revert it back to the hint text
              _isListening = false;
            }
          },
        );
      }
    } else {
      setState(() {
        _isListening = false; // Stop listening when button is pressed again
        _text = "Press the button to start speaking"; // Revert it back to the hint text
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

  final RegExp numberRegex = RegExp(r'\d+'); // Match digits in a row, + means there can be more than one e.g. one and five = 15
  final match = numberRegex.firstMatch(recognizedWords);

  // If there is a match then parse it into an integer and print to see it
  if (match != null) {
    detectedNumber = int.parse(match.group(0)!); // Parse the first match
    print('Detected number from regular expression: $detectedNumber'); // Different console logs to see which condition was executed
  }

  // If no number was detected from regular expression, check written numbers from the map
  if (detectedNumber == 0) {
    for (String word in recognizedWords.split(' ')) {
      // Check if the word (number) is present in my hardcoded map
      if (wordToDigit.containsKey(word.toLowerCase())) {
        detectedNumber = wordToDigit[word.toLowerCase()]!;

        print('Detected number from array: $detectedNumber'); // Different console logs to see which condition was executed
        break; // Exit loop after finding the first match
      }
    }
  }

  // Only increment tiles if a valid number is detected
  if (detectedNumber > 0) {
    setState(() {
      _numberOfTiles += detectedNumber; // Increment the number of tiles by digit given by the user
    });

    print('Updated number of tiles: $_numberOfTiles'); // See the current amount
  } 
  else {
    print('No number detected in speech'); // In case of no number detected from speech nothing happens, print to know
  }
}

// Simple UI with the speech displayed, and button to initalize it. To be replaced with regular app UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buurtwerf Appq'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _text,
              style: const TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _listen,
              child: Text(_isListening ? 'Stop Listening' : 'Start Listening'),
            ),

            const SizedBox(height: 20),
            Text('$_numberOfTiles tiles removed in total'),

            ElevatedButton(
                onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TileAdding())
                );
              },
              child: Text('Open Tile game'),
            )
          ],
        ),
      ),
    );
  }
}

//For testing make tile adding code
class TileAdding extends StatefulWidget {
  const TileAdding({super.key});

  @override
  State<TileAdding> createState() => _TileAddingState();
}

class _TileAddingState extends State<TileAdding> {

  List<Widget> _tiles = []; // Populate this list with tiles after
  var _tilesVisual = 0;

  void addNew() { //Add the widget to the tree whenever pressed
    setState(() {
      _tiles.add(tileWidget());
    });
  }

  void removeTile() {
    setState(() { // With set state it also removes the tile from the UI not just list
      if (_tiles.isNotEmpty) {
        _tiles.removeLast();
      }
      else {
        print('Add sth to the list'); //If the list is empty do nothing and print message
      }
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buurtwerf app')
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(padding: const EdgeInsets.all(16.0),
          child: Column(
            
            children: [
              Text('Tile incrementing', 
                textAlign: TextAlign.center,),
          
              ElevatedButton(onPressed: addNew, 
              child: 
                Text('Add new')),

              ElevatedButton(onPressed: removeTile, 
              child: 
                Text('Remove tile')),
              
              Text('Amount of tiles ${{_tiles.length}}'),
        
              Column(
                  children: _tiles, // Basically display the list which technically appends widget everytime u press button so it's visible in the UI
              ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}

class tileWidget extends StatelessWidget {
  const tileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      width: 50,
      height: 50,
      margin: EdgeInsets.symmetric(vertical: 5.0), 
    );
  }
}