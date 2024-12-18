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

  Future<void> _requestPermission() async {
    final status = await Permission.camera.request();

    setState(() {
      _permissionStatus = status;
    });

    if (status.isGranted) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => AddWorkScreen(cameras: widget.cameras)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Camera permission is required to proceed.")));
    }
  }

  // PermissionStatus? _permissionStatus;

  // // final firstCamera = _cameras.first;

  // Future<void> _requestPermission() async {
  //   // Request camera permission
  //   final status = await Permission.camera.request();

  //   setState(() {
  //     _permissionStatus = status; // Update the permission s
  //   });

  //   // Check the permission
  //   if (status.isGranted) {
  //     // Permission granted, navigate to the next screen
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //           builder: (context) =>
  //               TakePictureScreen(camera: widget.cameras.first)),
  //     );
  //   } else if (status.isDenied) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //           content: Text("Camera permission is required to proceed.")),
  //     );
  //   }
  //   ;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Permission Screen")),
      body: Center(
          child: Stack(
        children: [
          Container(
            child: Center(
              child: ElevatedButton(
                onPressed: _requestPermission,
                child: const Text("Take a photo"),
              ),
            ),
          ),
        ],
      )),
    );
  }
}

Future<void> main() async {
  //load camera list when the app starts
  WidgetsFlutterBinding.ensureInitialized();
  _cameras = await availableCameras();
  runApp(MyApp(cameras: _cameras));
}

//Attempt

class AddWorkScreen extends StatefulWidget {
  final List<CameraDescription> cameras;

  const AddWorkScreen({super.key, required this.cameras});

  @override
  State<AddWorkScreen> createState() => _AddWorkScreenState();
}

class _AddWorkScreenState extends State<AddWorkScreen> {
  final ImagePicker _picker = ImagePicker();
  List<File> photos = [];
  //  final List<File> _photos = []; might need this instead of the one above to store photos

  //Function to pick image from gallery
  Future<void> _pickFromGallery() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images != null) {
      setState(() {
        photos.addAll(images.map((e) => File(e.path)));
      });
    }
  }

  // Function to delete a photo
  void _deletePhoto(int index) {
    setState(() {
      photos.removeAt(index);
    });
  }

  // Open photo larger to view and delete
  void _openPhotoViewer() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PhotoViewer(
          photos: photos,
          onDelete: _deletePhoto,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Work', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Photo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                // Camera Icon Button with Navigation
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CameraPhotoScreen(
                                camera: widget.cameras.first)),
                      );
                    },
                    child: Container(
                      width: 10,
                      height: 120,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6DBF80),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.camera_alt,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                // Gallery Icon Button
                Expanded(
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6DBF80), // Green background color
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      onPressed:
                          _pickFromGallery, // Add functionality to upload photos
                      icon: const Icon(
                        Icons.photo_library,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Row(
              children: [
                // Thumbnails
                Expanded(
                  child: Image.network(
                    'https://', // img url
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Image.network(
                    'https://', // imag url
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  '... View',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// View Photo
//
class PhotoViewer extends StatelessWidget {
  final List<File> photos;
  final Function(int) onDelete;

  const PhotoViewer({required this.photos, required this.onDelete, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo Viewer'),
      ),
      body: photos.isEmpty
          ? const Center(child: Text('No photos added yet!'))
          : GridView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: photos.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    // Photo
                    Positioned.fill(
                      child: Image.file(
                        photos[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Delete Icon Overlay
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: GestureDetector(
                          onTap: () => onDelete(index),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white70,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.all(5),
                            child: const Icon(
                              Icons.delete_outline,
                              size: 30,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

//
//

//new//
//

// class HomeScreen extends StatefulWidget {
//   final List<CameraDescription> cameras;
//   const HomeScreen({super.key, required this.cameras});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   List<File> selectedPhotos = []; // Stores selected/taken photos

//   void _navigateToCamera() async {
//     final photos = await Navigator.push(
//       context,
//       MaterialPageRoute(
//           builder: (context) =>
//               CameraPhotoScreen(camera: widget.cameras.first)),
//     );

//     if (photos != null && photos is List<File>) {
//       setState(() {
//         selectedPhotos.addAll(photos);
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Home Screen")),
//       body: selectedPhotos.isEmpty
//           ? const Center(
//               child: Text(
//                 "No photos yet. Tap '+' to add photos.",
//                 style: TextStyle(fontSize: 18),
//               ),
//             )
//           : GridView.builder(
//               padding: const EdgeInsets.all(10),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3, // 3 images per row
//                 crossAxisSpacing: 5,
//                 mainAxisSpacing: 5,
//               ),
//               itemCount: selectedPhotos.length,
//               itemBuilder: (context, index) {
//                 return Image.file(
//                   selectedPhotos[index],
//                   fit: BoxFit.cover,
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _navigateToCamera,
//         backgroundColor: Colors.deepPurple,
//         child: const Icon(Icons.add_a_photo),
//       ),
//     );
//   }
// }

//Upload from library
class UploadLibrary extends StatefulWidget {
  final bool camera;
  const UploadLibrary({super.key, required this.camera});

  @override
  State<UploadLibrary> createState() => _UploadLibraryState();
}

class _UploadLibraryState extends State<UploadLibrary> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;
  final ImagePicker _picker = ImagePicker();
  List<File> photos = [];

  // Future<void> _pickFromGallery() async {
  //   final List<XFile> images = await _picker.pickMultiImage();
  //   if (images != null) {
  //     setState(() {
  //       photos.addAll(images.map((e) => File(e.path)));
  //     });
  //   }
  // }

  void _done() {
    Navigator.pop(context, photos);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Take or Upload Photos"),
        backgroundColor: Colors.deepPurple,
        actions: [
          TextButton(
            onPressed: _done,
            child: const Text(
              "Done",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<void>(
              future: _initializeControllerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return CameraPreview(_controller);
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
          const SizedBox(height: 10),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),
              itemCount: photos.length,
              itemBuilder: (context, index) {
                return Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Image.file(
                      photos[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          photos.removeAt(index);
                        });
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

//

class CameraPhotoScreen extends StatefulWidget {
  final CameraDescription camera;
  const CameraPhotoScreen({super.key, required this.camera});

  @override
  State<CameraPhotoScreen> createState() => _CameraPhotoScreenState();
}

class _CameraPhotoScreenState extends State<CameraPhotoScreen> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;
  final ImagePicker _picker = ImagePicker();

  List<File> photos = []; // Stores multiple selected photos

  @override
  void initState() {
    super.initState();
    _controller = CameraController(widget.camera, ResolutionPreset.medium);
    _initializeControllerFuture = _controller.initialize();
  }

  Future<void> _takePhoto() async {
    try {
      await _initializeControllerFuture;
      final XFile image = await _controller.takePicture();
      setState(() => photos.add(File(image.path)));
    } catch (e) {
      print(e);
    }
  }

  Future<void> _pickFromGallery() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images != null) {
      setState(() {
        photos.addAll(images.map((e) => File(e.path)));
      });
    }
  }

  void _done() {
    Navigator.pop(context, photos);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Take or Upload Photos"),
          backgroundColor: Colors.deepPurple,
          actions: [
            TextButton(
              onPressed: _done,
              child: const Text(
                "Done",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: FutureBuilder<void>(
                future: _initializeControllerFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return CameraPreview(_controller);
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _takePhoto,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Take Photo"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 10),
            //     Expanded(
            //       child: GridView.builder(
            //         padding: const EdgeInsets.all(10),
            //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //           crossAxisCount: 3,
            //           crossAxisSpacing: 5,
            //           mainAxisSpacing: 5,
            //         ),
            //         itemCount: photos.length,
            //         itemBuilder: (context, index) {
            //           return Stack(
            //             alignment: Alignment.topRight,
            //             children: [
            //               Image.file(
            //                 photos[index],
            //                 fit: BoxFit.cover,
            //                 width: double.infinity,
            //                 height: double.infinity,
            //               ),
            //               IconButton(
            //                 icon: const Icon(Icons.delete, color: Colors.red),
            //                 onPressed: () {
            //                   setState(() {
            //                     photos.removeAt(index);
            //                   });
            //                 },
            //               ),
            //             ],
            //           );
            //         },
            //       ),
            //     ),
          ],
        ));
  }
}

//

// class TakePictureScreen extends StatefulWidget {
//   final CameraDescription camera;

//   const TakePictureScreen({super.key, required this.camera});

//   @override
//   State<TakePictureScreen> createState() => CameraScreen();
// }

// class CameraScreen extends State<TakePictureScreen> {
//   List<dynamic> pictures = [];
//   //   setState(() {
//   //   pictures.add(image.path);
//   // });

//   late CameraController _controller;
//   late Future<void> _initializeControllerFuture;
//   dynamic cameraPhoto = ImageSource.camera;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Take a picture')),
//       body: FutureBuilder<void>(
//         future: _initializeControllerFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.done) {
//             // If the Future is complete, display the preview.
//             return CameraPreview(_controller);
//           } else {
//             return const Center(child: CircularProgressIndicator());
//           }
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         // Provide an onPressed callback.
//         onPressed: () async {
//           // Take the Picture in a try / catch block. If anything goes wrong,
//           // catch the error.
//           try {
//             // Ensure that the camera is initialized.
//             await _initializeControllerFuture;

//             // Attempt to take a picture and get the file `image`
//             // where it was saved.
//             final image = await _controller.takePicture();

//             if (!context.mounted) return;

//             setState(() {
//               pictures.add(image.path);
//             });

//             print("Picture saved at: ${image.path}");
//             print("Current pictures: $pictures");

//             // If the picture was taken, display it on a new screen.

//             pictures.add(image.path);
//             await Navigator.of(context).push(
//               MaterialPageRoute(
//                 builder: (context) =>
//                     DisplayPictureScreen(imagePath: image.path),
//               ),
//             );
//           } catch (e) {
//             // If an error occurs, log the error to the console.
//             print(e);
//           }
//         },
//         child: const Icon(Icons.camera_alt),
//       ),
//     );
//   }

//   @override
//   void initState() {
//     super.initState();
//     // display the current output from the Camera,

//     _controller = CameraController(
//       // Get a specific camera from the list of available cameras.
//       widget.camera,

//       ResolutionPreset.medium,
//     );

//     _initializeControllerFuture = _controller.initialize();
//   }

//   @override
//   void dispose() {
//     // Dispose of the controller when the widget is disposed.
//     _controller.dispose();
//     super.dispose();
//   }
// }

// class DisplayPictureScreen extends StatelessWidget {
//   final String imagePath;

//   const DisplayPictureScreen({super.key, required this.imagePath});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Display the Picture')),
//       // The image is stored as a file on the device. Use the `Image.file`
//       // constructor with the given path to display the image.
//       body: Image.file(File(imagePath)),
//     );
//   }
// }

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
