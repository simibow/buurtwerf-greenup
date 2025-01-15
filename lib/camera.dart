import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:industry_project/utils/app_colors.dart';
import 'package:permission_handler/permission_handler.dart';

import 'views/home_page.dart';
//
// class MyApp extends StatelessWidget {
//   final List<CameraDescription> cameras;
//   const MyApp({super.key, required this.cameras});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Camera Permission App',
//       home: AddWorkScreen(cameras: cameras),
//     );
//   }
// }

//permission screen

// Get the list of cameras on the device
// late List<CameraDescription> _cameras;

class PermissionScreen extends StatefulWidget {
  final List<CameraDescription> cameras;
  final int tiles;
  const PermissionScreen(
      {super.key, required this.cameras, required this.tiles});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

//Permission as well

class _PermissionScreenState extends State<PermissionScreen> {
  // PermissionStatus? _permissionStatus;

  Future<void> _requestPermission() async {
    final status = await Permission.camera.request();

    // setState(() {
    //   _permissionStatus = status;
    // });

    if (mounted) {
      if (status.isGranted) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => AddWorkScreen(
                      cameras: widget.cameras,
                      tiles: widget.tiles,
                    )));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text("Camera permission is required to proceed.")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Permission Screen")),
      body: Center(
          child: Stack(
        children: [
          Center(
            child: ElevatedButton(
              onPressed: _requestPermission,
              child: const Text("Take a photo"),
            ),
          ),
        ],
      )),
    );
  }
}

class AddressData {
  final String address;

  AddressData(this.address);
}

final List<AddressData> _allAddressData = [
  AddressData('Bennekelstraat 129A, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 131, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 135, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 95, 5654 DC Eindhoven'),
  AddressData('Bennekelstraat 19, 5654 DB Eindhoven'),
  AddressData('Bennekelstraat 121, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 125, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 137, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 145, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 151, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 155, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 159, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 165, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 171, 5654 DD Eindhoven'),
  AddressData('Bennekelstraat 175, 5654 DD Eindhoven'),
];

class AddWorkScreen extends StatefulWidget {
  final int tiles;
  final List<CameraDescription> cameras;

  const AddWorkScreen({
    super.key,
    required this.cameras,
    required this.tiles,
  });

  @override
  State<AddWorkScreen> createState() => _AddWorkScreenState();
}

// Future<http.Response> fetchAlbum() {
//   return http.get(Uri.parse(
//       'https://jsonplaceholder.typicode.com/albums/1')); //add database instead
// }
void _runFilter(String enteredKeyword) {
  if (enteredKeyword.isEmpty) {
    _filteredAddressData = []; // Keep empty list when search is empty
  } else {
    _filteredAddressData = _allAddressData
        .where((data) =>
            data.address.toLowerCase().contains(enteredKeyword.toLowerCase()))
        .toList();
  }
}

List<AddressData> _filteredAddressData = List.from(_allAddressData);

class Search extends StatefulWidget {
  // const Search({Key? key}) : super(key: key);
  const Search({super.key});

  @override
  State<Search> createState() => _SearchAddress();
}

class _SearchAddress extends State<Search> {
  AddressData? _selectedAddress;

  // Toggle address selection (deselect if already selected, select the new one)
  void _toggleAddressSelection(AddressData address) {
    setState(() {
      if (_selectedAddress == address) {
        _selectedAddress = null; // Deselect if the same address is clicked
      } else {
        _selectedAddress = address; // Select the new address
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (value) {
              setState(() {
                _runFilter(value); // Run the filter when the text changes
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
        const SizedBox(height: 16),
        // Only display the selected address if one is selected
        if (_selectedAddress != null) ...[
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6DBF80),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              title: Text(
                _selectedAddress!.address, // Show the selected address
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                _toggleAddressSelection(
                    _selectedAddress!); // Deselect the address
              },
              trailing: const Icon(
                Icons.check,
                color: Colors.white,
              ),
            ),
          ),
        ] else if (_filteredAddressData.isNotEmpty) ...[
          // Only show the filtered list of addresses if the search is not empty
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6DBF80),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _filteredAddressData.length,
              itemBuilder: (context, index) {
                final data = _filteredAddressData[index];
                return ListTile(
                  title: Text(
                    data.address,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    _toggleAddressSelection(data); // Select the address
                  },
                );
              },
            ),
          ),
        ],
        // If no results found and search is empty, show a message
        if (_filteredAddressData.isEmpty && _selectedAddress == null) ...[
          const Center(
            child: Text('No addresses found or nothing selected'),
          ),
        ]
      ],
    );
  }
}

class _AddWorkScreenState extends State<AddWorkScreen> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  final ImagePicker _picker = ImagePicker();

  List<File> photos = [];
  //  final List<File> _photos = []; might need this instead of the one above to store photos

  //Function to pick image from gallery
  AddressData? _selectedAddress;

  // final List<File> _photos = []; // List to store photos

  // Function to pick a photo from the gallery
  Future<void> _pickFromGallery() async {
    final List<XFile> images = await _picker.pickMultiImage();
    setState(() {
      photos.addAll(images.map((e) => File(e.path)));
    });
  }

  // To go to camra photo screen CameraPhotoScreen
  Future<void> _openCamera() async {
    final List<File>? capturedPhotos = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraPhotoScreen(camera: widget.cameras.first),
      ),
    );

    if (capturedPhotos != null) {
      setState(() {
        photos.addAll(capturedPhotos);
      });
    }
  }

  void _toggleAddressSelection(AddressData address) {
    setState(() {
      if (_selectedAddress == address) {
        _selectedAddress = null; // remove address if clicked an other rime
      } else {
        _selectedAddress = address; // Select the new address
      }
    });
  }

  // flower

  String _getScientificName(String flower) {
    const scientificNames = {
      "Rose": "Rosa",
      "Tulip": "Tulipa",
      "Daffodil": "Narcissus",
      "Sunflower": "Helianthus",
      "Orchid": "Orchidaceae",
      "Lily": "Lilium",
      "Daisy": "Bellis perennis",
      "Jasmine": "Jasminum",
      "Marigold": "Tagetes",
    };
    return scientificNames[flower] ?? "Unknown";
  }

  final TextEditingController _searchController = TextEditingController();
  final List<String> allFlowers = [
    "Rose",
    "Tulip",
    "Daffodil",
    "Sunflower",
    "Orchid",
    "Lily",
    "Daisy",
    "Jasmine",
    "Marigold"
  ];
  List<String> displayedFlowers = [];
  List<String> selectedFlowers = [];
  // File? _imageFile;

//This is searc for flowers
  void _searchFlowers(String query) {
    setState(() {
      displayedFlowers = allFlowers
          .where((flower) => flower.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

//Search for flowers
  void _toggleFlowerSelection(String flower) {
    setState(() {
      if (selectedFlowers.contains(flower)) {
        selectedFlowers.remove(flower);
      } else {
        selectedFlowers.add(flower);
      }
    });
  }

  //
  String? selectedAddress;
  @override
  void initState() {
    super.initState();
    displayedFlowers = List.from(allFlowers);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.topLinearGradient,
            AppColors.bottomLinearGradient
          ], // Green color for entire page with gradient
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Add Work'),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Expanded(
                //   child: Search(
                //     onAddressSelected: (value) {
                //       setState(() {
                //         selectedAddress = value;
                //       });
                //     },
                //   ),
                // ),
                // if (selectedAddress != null)
                //   Text(
                //     "Selected Address: $selectedAddress",
                //     style: const TextStyle(
                //       fontSize: 18,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Photo',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: _openCamera,
                              child: Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6DBF80),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Center(
                                  child: Icon(Icons.camera_alt,
                                      size: 60, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: _pickFromGallery,
                              child: Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6DBF80),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Center(
                                  child: Icon(Icons.photo_library,
                                      size: 60, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      photos.isEmpty
                          //// This
                          ? const Center(child: Text('No photos added yet!'))
                          : GridView.builder(
                              shrinkWrap: true, // overflow
                              physics:
                                  const NeverScrollableScrollPhysics(), // no scroll in grid
                              itemCount: photos.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemBuilder: (context, index) {
                                return Stack(
                                  children: [
                                    Positioned.fill(
                                      child: Image.file(
                                        photos[index],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            photos.removeAt(index);
                                          });
                                        },
                                        child: const Icon(Icons.delete,
                                            color: Colors.red),
                                      ),
                                    ),
                                  ],
                                );
                              },
                              ///////////////////////////////////////////
                            ),

                      const SizedBox(height: 40),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                              child: Image.asset(
                                "assets/images/stacked.png",
                              ),
                            ),
                            const SizedBox(width: 8),
                            SpacedColumn(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AutoText(
                                      "${(widget.tiles * 0.09).toStringAsPrecision(2)} m²",
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      textColor: _appDelegate.getColor("Dark"),
                                    ),
                                    const AutoText("greened",
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AutoText(
                                      "nb_tiles".trWithArg(
                                          context, {"tiles": widget.tiles}),
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      textColor: _appDelegate.getColor("Dark"),
                                    ),
                                    const AutoText("removed",
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500),
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                      ),

                      //////////////////
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF6DBF80),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [CustomShadows.regular.value],
                        ),
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            const Align(
                              alignment: Alignment
                                  .centerLeft, // Keeps the text aligned to the left
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: 10.0), // Slightly move to the right
                                child: Text(
                                  'Search for address',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 255, 255, 255),
                                  ),
                                ),
                              ),
                            ),

                            TextField(
                              onChanged: (value) {
                                setState(() {
                                  _runFilter(value); // filter
                                });
                              },
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16.0, horizontal: 12.0),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color.fromARGB(255, 0, 0,
                                          0), // Change the color here
                                      width: 5.0),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                hintText: 'Search for the address',
                                hintStyle: const TextStyle(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                ),
                              ),
                            ),
                            const SizedBox(height: 46),
                            // Only display the selected address if one is selected
                            if (_selectedAddress != null) ...[
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6DBF80),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: ListTile(
                                  title: Text(
                                    _selectedAddress!.address, //show address
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  onTap: () {
                                    _toggleAddressSelection(
                                        _selectedAddress!); // undo selected address3+
                                  },
                                  trailing: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ] else if (_filteredAddressData.isNotEmpty) ...[
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6DBF80),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: _filteredAddressData.length,
                                  itemBuilder: (context, index) {
                                    final data = _filteredAddressData[index];
                                    return ListTile(
                                      title: Text(
                                        data.address,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      onTap: () {
                                        _toggleAddressSelection(
                                            data); // Select the address
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                            // If nothing found and search is empty, show a message
                            if (_filteredAddressData.isEmpty &&
                                _selectedAddress == null) ...[
                              const Center(
                                child: Text('No addresses found'),
                              ),
                            ]
                          ],
                        ),
                      ),
                      ////////////////////////this

                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF6DBF80), // Background color
                          borderRadius:
                              BorderRadius.circular(16), // Rounded corners

                          boxShadow: [CustomShadows.regular.value],
                        ),
                        padding: const EdgeInsets.all(
                            16), // Padding inside the container
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Add Flowers',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(
                                    255, 255, 255, 255), // White text color
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _searchController,
                              onChanged: _searchFlowers, // Function flowers
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 16.0,
                                  horizontal: 12.0,
                                ),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: Color.fromARGB(
                                        255, 255, 255, 255), // Outline color
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                hintText: 'Search flowers...',
                                hintStyle: const TextStyle(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                ),
                                prefixIcon: const Icon(Icons.search,
                                    color: Colors.grey),
                              ),
                            ),
                            const SizedBox(height: 20),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: displayedFlowers.length,
                              itemBuilder: (context, index) {
                                final flower = displayedFlowers[index];
                                final isSelected =
                                    selectedFlowers.contains(flower);
                                return ListTile(
                                  title: Text(
                                    flower,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.white,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                  subtitle: AutoText(
                                    _getScientificName(flower),
                                    textColor: Colors.white,
                                    fontWeight: FontWeight.w200,
                                  ),
                                  trailing: IconButton(
                                    onPressed: () =>
                                        _toggleFlowerSelection(flower),
                                    icon: Container(
                                      width: 60.0, // Adjust size as needed
                                      height: 60.0, // Adjust size as needed
                                      decoration: const BoxDecoration(
                                        color: Colors
                                            .white, // Set the color of the circle
                                        shape: BoxShape
                                            .circle, // Makes it circular
                                      ),
                                      child: Icon(
                                        isSelected ? Icons.close : Icons.add,
                                        color: isSelected
                                            ? Colors.red
                                            : Colors.black,
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                  onTap: () => _toggleFlowerSelection(flower),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                RoundedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const HomePage(), // Correct syntax: Use the class name, not the file name
                      ),
                    );
                  },
                  color: AppDelegate.getInstance().getColor("Dark"),
                  text: 'Add Work',
                  textColor: Colors.white,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        // All your widgets here
      ),
    );
  }
}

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
  // final ImagePicker _picker = ImagePicker();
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
  // final ImagePicker _picker = ImagePicker();

  List<File> photos = []; // Stores multiple selected photos

  @override
  void initState() {
    super.initState();
    // displayedFlowers = List.from(allFlowers);
    _controller = CameraController(widget.camera, ResolutionPreset.medium);
    _initializeControllerFuture = _controller.initialize();
  }

  Future<void> _takePhoto() async {
    try {
      await _initializeControllerFuture;
      final XFile image = await _controller.takePicture();
      setState(() => photos.add(File(image.path)));
    } catch (e) {
      debugPrint(e.toString());
    }
  }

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
      // appBar: AppBar(
      //   // title: const Text("Take or Upload Photos"),
      //   // backgroundColor: Colors.deepPurple,
      //   actions: [
      //     TextButton(
      //       onPressed: _done,
      //       child: const Text(
      //         "Done",
      //         style: TextStyle(color: Colors.black, fontSize: 16),
      //       ),
      //     ),
      //   ],
      // ),

      body: Stack(
        children: [
          // Camera
          Column(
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
            ],
          ),

          Positioned(
            bottom: 20,
            left: 20,
            child: ElevatedButton(
              onPressed: _done,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    AppDelegate.getInstance().getColor("Dark"), // Button color
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Done",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: GestureDetector(
              onTap: _takePhoto,
              child: Container(
                width: 80.0,
                height: 80.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Center(
                  child: Container(
                    width: 60.0,
                    height: 60.0,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
