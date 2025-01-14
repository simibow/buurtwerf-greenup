import 'package:flutter/material.dart';

// Address data model
class AddressData {
  final String address;

  AddressData(this.address);
}

// Example data for addresses
final List<AddressData> _allAddressData = [
  AddressData('123 Main Street, Springfield'),
  AddressData('456 Elm Street, Gotham'),
  AddressData('789 Maple Avenue, Metropolis'),
  AddressData('101 Oak Lane, Smallville'),
];

List<AddressData> _filteredAddressData = List.from(_allAddressData);

void _runFilter(String enteredKeyword) {
  if (enteredKeyword.isEmpty) {
    _filteredAddressData = _allAddressData;
  } else {
    _filteredAddressData = _allAddressData
        .where((data) =>
            data.address.toLowerCase().contains(enteredKeyword.toLowerCase()))
        .toList();
  }
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 255, 255, 255),
                Color(0xFF6DBF80),
              ], // Green color for entire page with gradient
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SearchPage(),
          ),
        ),
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (value) {
              setState(() {
                _runFilter(value);
              });
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              hintText: 'Search for an address',
              hintStyle: const TextStyle(
                color: Color(0xFFE0E0E0),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _filteredAddressData.length,
            itemBuilder: (context, index) {
              final data = _filteredAddressData[index];
              return AddressCard(data: data);
            },
          ),
        ),
      ],
    );
  }
}

class AddressCard extends StatelessWidget {
  final AddressData data;

  const AddressCard({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddressPage(data: data),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF42A5F6), Color(0xFF1A237E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, size: 50, color: Colors.white),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.address,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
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

class AddressPage extends StatelessWidget {
  final AddressData data;

  const AddressPage({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F1F),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A0F1F), Color(0xFF0D47A1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              data.address,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class _searchAddress extends StatefulWidget {
//   const _searchAddress({super.key});

//   @override
//   SearchAddressScreen createState() => SearchAddressScreen();
// }

// class SearchAddressScreen extends State<_searchAddress> {
//   // Address list
//   final List<String> allAddress = [
//     "Rose",
//     "Tulip",
//     "Daffodil",
//     "Sunflower",
//     "Orchid",
//     "Lily",
//     "Daisy",
//     "Jasmine",
//     "Marigold"
//   ];

//   // Map for address translation
//   final Map<String, String> NamesAddress = {
//     "Rose": "Rosa",
//     "Tulip": "Tulipa",
//     "Daffodil": "Narcissus",
//     "Sunflower": "Helianthus",
//     "Orchid": "Orchidaceae",
//     "Lily": "Lilium",
//     "Daisy": "Bellis perennis",
//     "Jasmine": "Jasminum",
//     "Marigold": "Tagetes",
//   };

//   // Variables for displayed and selected addresses
//   List<String> displayedAddress = [];
//   List<String> selectedAddress = [];

//   // Search address based on query
//   void _searchAddress(String query) {
//     setState(() {
//       displayedAddress = allAddress
//           .where(
//               (address) => address.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     });
//   }

//   // Toggle address selection
//   void _toggleAddressSelection(String address) {
//     setState(() {
//       if (selectedAddress.contains(address)) {
//         selectedAddress.remove(address);
//       } else {
//         selectedAddress.add(address);
//       }
//     });
//   }

//   // Text controller for search input
//   final TextEditingController _searchController = TextEditingController();

//   // Initialize the state with all addresses displayed
//   @override
//   void initState() {
//     super.initState();
//     displayedAddress = List.from(allAddress);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Search Address"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
//             TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 hintText: "Search for Address...",
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onChanged: _searchAddress,
//             ),
//             const SizedBox(height: 16),
//             if (selectedAddress.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Selected Address:",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Wrap(
//                       spacing: 8,
//                       runSpacing: 8,
//                       children: selectedAddress
//                           .map(
//                             (address) => Chip(
//                               label: Text(address),
//                               deleteIcon: const Icon(Icons.close),
//                               onDeleted: () => _toggleAddressSelection(address),
//                             ),
//                           )
//                           .toList(),
//                     ),
//                   ],
//                 ),
//               ),
//             const SizedBox(height: 16),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: displayedAddress.length,
//                 itemBuilder: (context, index) {
//                   final address = displayedAddress[index];
//                   return ListTile(
//                     title: Text(address),
//                     trailing: IconButton(
//                       icon: Icon(
//                         selectedAddress.contains(address)
//                             ? Icons.check_box
//                             : Icons.check_box_outline_blank,
//                       ),
//                       onPressed: () => _toggleAddressSelection(address),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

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

// // flower
// final TextEditingController _searchController = TextEditingController();
// final List<String> allFlowers = [
//   "Rose",
//   "Tulip",
//   "Daffodil",
//   "Sunflower",
//   "Orchid",
//   "Lily",
//   "Daisy",
//   "Jasmine",
//   "Marigold"
// ];
// List<String> displayedFlowers = [];
// List<String> selectedFlowers = [];
// File? _imageFile;

// void _searchFlowers(String query) {
//   setState(() {
//     displayedFlowers = allFlowers
//         .where((flower) => flower.toLowerCase().contains(query.toLowerCase()))
//         .toList();
//   });
// }

// void _toggleFlowerSelection(String flower) {
//   setState(() {
//     if (selectedFlowers.contains(flower)) {
//       selectedFlowers.remove(flower);
//     } else {
//       selectedFlowers.add(flower);
//     }
//   });
// }

//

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

//for flower part of page
class Flower {}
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
