import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:video_player/video_player.dart';
import 'package:permission_handler/permission_handler.dart';

class MyApp extends StatelessWidget {
  final List<CameraDescription> cameras;
  const MyApp({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Camera Permission App',
      home: PermissionScreen(cameras: cameras),
    );
  }
}

//permission screen

// Get the list of cameras on the device
late List<CameraDescription> _cameras;

class PermissionScreen extends StatefulWidget {
  final List<CameraDescription> cameras;
  const PermissionScreen({super.key, required this.cameras});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

//Permission as well

class _PermissionScreenState extends State<PermissionScreen> {
  PermissionStatus? _permissionStatus;

  // final firstCamera = _cameras.first;

  Future<void> _requestPermission() async {
    // Request camera permission
    final status = await Permission.camera.request();

    setState(() {
      _permissionStatus = status; // Update the permission s
    });

    // Check the permission
    if (status.isGranted) {
      // Permission granted, navigate to the next screen
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                TakePictureScreen(camera: widget.cameras.first)),
      );
    } else if (status.isDenied) {
      // Permission denied, show a message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Camera permission is required to proceed.")),
      );
    }
    ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Permission Screen")),
      body: Center(
        child: ElevatedButton(
          onPressed: _requestPermission,
          child: const Text("Take a photo"),
        ),
      ),
    );
  }
}

Future<void> main() async {
  //load camera list when the app starts
  WidgetsFlutterBinding.ensureInitialized();
  _cameras = await availableCameras();
  runApp(MyApp(cameras: _cameras));
}

class TakePictureScreen extends StatefulWidget {
  const TakePictureScreen({
    super.key,
    required this.camera,
  });

  final CameraDescription camera;

  @override
  CameraScreen createState() => CameraScreen();
}

class CameraScreen extends State<TakePictureScreen> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;
  dynamic cameraPhoto = ImageSource.camera;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initializeControllerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          // Camera is ready; display the live camera feed

          // return cameraPhoto;
          return CameraPreview(_controller);
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // display the current output from the Camera,

    _controller = CameraController(
      // Get a specific camera from the list of available cameras.
      widget.camera,

      ResolutionPreset.medium,
    );

    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed.
    _controller.dispose();
    super.dispose();
  }

  // @override
  // Widget build(BuildContext context) {
  //   // Fill this out in the next steps.
  //   return Container();
  // }
}

//Permssion done
//
// class _CameraAppState extends State<CameraApp> {
//   late CameraController controller;

//   @override
//   void initState() {
//     super.initState();
//     controller = CameraController(_cameras[0], ResolutionPreset.max);
//     //1 would be the front camera
//     controller.initialize().then((_) {
//       if (!mounted) {
//         return;
//       }
//       setState(() {});
//     }).catchError((Object e) {
//       if (e is CameraException) {
//         switch (e.code) {
//           case 'CameraAccessDenied':
//             // Handle access errors here.
//             break;
//           default:
//             // Handle other errors here.
//             break;
//         }
//       }
//     });
//   }
// }

// dynamic denied= PermissionStatus.denied;
// dynamic granted= PermissionStatus.granted;
// final status = await Permission.camera.request();

//  setState(() {
//   _permissionStatus = status; // Update the permission status
//   });
//   Future<void> _requestPermission() async {

//     if (status.isGranted) {
//     // Permission granted, navigate to the next screen
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => const CameraScreen()),
//     );
//   } else if (status.isDenied) {
//     // Permission denied, show a message
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Camera permission is required to proceed.")),
//     );
//   }
// }
//  if( denied==true){

//  }
//  else if(granted){

//  }
// else if (status.isPermanentlyDenied) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text(
//           "Camera permission is permanently denied. Please enable it in the app settings.",
//         ),
