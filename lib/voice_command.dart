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
// which allows for checking for a match from text inputs. Issue here is that STT writes the digits in strings not integers so they need to be coded beforehand
  // void _detectNumber(String recognizedWords) {
  //   final RegExp numberRegex = RegExp(r'\d+'); // Look for digits in a row, not one but also more e.g. 15
  //   final match = numberRegex.firstMatch(recognizedWords);

  //   if (match != null) {
  //     // Extract the number from the match and parse it to be able to increment tiles
  //     final detectedNumber = int.parse(match.group(0)!);

  //     // Increment the number of tiles with the number said by the user
  //     setState(() {
  //       _numberOfTiles += detectedNumber;
  //     });

  //     print('Detected number: $detectedNumber');
  //     print('Updated number of tiles: $_numberOfTiles');
  //   } else {
  //     print('No number detected in speech');
  //   }
  // }

  void _detectNumber(String recognizedWords) {

  // Array of written numbers to their digit equivalents because stt doesnt recognize them by itself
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
    'eleven': 11,
    'twelve': 12,
    'thirteen': 13,
    'fourteen': 14,
    'fifteen': 15,
  };

  int detectedNumber = 0; // To store the detected number

  // Split the recognized words into individual words
  for (String word in recognizedWords.split(' ')) {
    // Check if the number exists in the array (assuming they wouldn't give high numbers I'd keep it only until 15)
    if (wordToDigit.containsKey(word.toLowerCase())) {
      detectedNumber = wordToDigit[word.toLowerCase()]!;

      setState(() {
        _numberOfTiles += detectedNumber; // Increment the number of tiles with the number said by the user
      });

      print('Detected written number: $detectedNumber');
      print('Updated number of tiles: $_numberOfTiles');

      break; // Exit loop after detecting the first number
    }
  }

  if (detectedNumber == 0) {
    print('No number detected in speech');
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
          ],
        ),
      ),
    );
  }
}