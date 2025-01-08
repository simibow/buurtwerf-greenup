import 'package:flutter/material.dart';
import 'dart:async';
import 'package:ar_flutter_plugin_flutterflow/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin_flutterflow/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin_flutterflow/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin_flutterflow/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin_flutterflow/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin_flutterflow/models/ar_anchor.dart';
import 'package:ar_flutter_plugin_flutterflow/datatypes/config_planedetection.dart';
import 'package:ar_flutter_plugin_flutterflow/datatypes/node_types.dart';
import 'package:ar_flutter_plugin_flutterflow/datatypes/hittest_result_types.dart';
import 'package:ar_flutter_plugin_flutterflow/models/ar_node.dart';
import 'package:ar_flutter_plugin_flutterflow/models/ar_hittest_result.dart';
import 'package:vector_math/vector_math_64.dart' as vector;
import 'package:just_audio/just_audio.dart';
// import 'home_page.dart';
import 'dart:math'as math;
import 'package:industry_project/components/tap_animation.dart';
import 'package:industry_project/components/tap_sequence_animation.dart';

// based on example code from the plugin's git: https://github.com/CariusLars/ar_flutter_plugin/blob/main/example/lib/examples/objectsonplanesexample.dart
// 3D model of avocado from: https://github.com/KhronosGroup/glTF-Sample-Assets

class ARMeasurement extends StatefulWidget {
  @override
  _ARMeasurementState createState() => _ARMeasurementState();
}

class _ARMeasurementState extends State<ARMeasurement> {
  late ARSessionManager arSessionManager; // handles tracking, session configuration, and ARView interactions
  late ARObjectManager arObjectManager; // handles AR objects like 3D models
  ARAnchorManager? arAnchorManager; // handles anchors in the AR scene

  List<ARNode> nodes = []; // to store 3D objects in the AR scene
  List<ARAnchor> anchors = []; // to store the anchors (reference points) in the AR scene
  List<vector.Vector3> anchorPositions = []; // to store the positions of the anchors in the AR scene
  // List<Offset> points = []; // to store the points that the user draws in the scene
  // List<vector.Vector3> polygonVertices = [];

  final audioPlayer = AudioPlayer(); // audio player for sound effects for anchor placement confirmation
  late Duration audioDuration; // duration of the anchor placement sound effect

  List<bool> _visibility = []; // Tracks visibility of each tap animation
  int _currentIndex = 0; // the currently visible tap animation

  final List<Offset> positions = [ // positions for the tap animations in the instructions modal (second page)
    Offset(0, 55),
    Offset(20, 10),
    Offset(150, 60),
    Offset(120, 100),
  ];

  @override
  void dispose() {
    super.dispose();
    arSessionManager.dispose();
    audioPlayer.dispose();
  }

  @override
  void initState() {
    super.initState();
    initAudio(); // init the audio player
    _visibility = List.generate(positions.length, (_) => false); // init visibility for each tap animation
    // INSTEAD OF PAGE INIT, DISPLAY THE MODAL AFTER PLANES HAVE BEEN DETECTED
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   showInstructionsDialog(context); // display a modal with instructions after the ui has built itself
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Area measurement'),
        ),
        body: Container(
            child: Stack(children: [
          ARView( // widget to render the AR scene
            onARViewCreated: onARViewCreated,
            planeDetectionConfig: PlaneDetectionConfig.horizontal, // enables detection of both horizontal and vertical planes
          ),
          Align(
            alignment: FractionalOffset.bottomCenter,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton( // Calculate the polygon area formed by the anchors
                    onPressed: calculatePolygonArea,
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(const Color.fromRGBO(4, 187, 47, 1.0)),
                      foregroundColor: WidgetStateProperty.all(Colors.black),
                      textStyle: WidgetStateProperty.all(
                        const TextStyle(
                          color: Colors.black, 
                          fontSize: 16, 
                        ),
                      ),
                    ),
                    child: Text("Calculate Area")
                  ),
                  TextButton( // Remove all anchors
                    onPressed: onRemoveEverything,
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      foregroundColor: WidgetStateProperty.all(Colors.black),
                      textStyle: WidgetStateProperty.all(
                        const TextStyle(
                          color: Color.fromRGBO(4, 187, 47, 1.0), 
                          fontSize: 16, 
                        ),
                      ),
                      // side: WidgetStateProperty.all(
                      //   const BorderSide(
                      //     color: Colors.black, // Black border
                      //     width: 1.0,         // Border width
                      //   ),
                      // ),
                    ),
                    child: Text("Remove Points")
                  ),
                ]),
          )
        ])));
  }

  void _startAnimationSequence() {
    Timer.periodic(Duration(seconds: 2), (timer) {
      setState(() {
        // Hide the previous circle
        _visibility[_currentIndex] = false;

        // Show the next circle
        _currentIndex = (_currentIndex + 1) % positions.length;
        _visibility[_currentIndex] = true;

        print("Current Index: $_currentIndex, Visibility: $_visibility");
        print("Positions: $positions");
      });
    });
  }

  // Modal for confirming the measured area
  // based on: https://www.educative.io/answers/how-to-use-modal-in-flutter 
  showModalDialog(BuildContext context, double area){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius:BorderRadius.circular(20.0)),
            child: Container(
            constraints: BoxConstraints(maxHeight: 200),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center, // center horizontally
                  mainAxisAlignment: MainAxisAlignment.center, // center vertically
                  mainAxisSize: MainAxisSize.min, // take only the necessary height
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        text:"Area measurement",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Colors.black,
                          wordSpacing: 1
                        )
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text('${area.toStringAsFixed(3)} m\u00b2',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 32,
                        color: Color.fromRGBO(3, 138, 34, 1.0),
                        wordSpacing: 1
                      )
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity, // expand the button to take the full width
                      child: TextButton(
                        onPressed: () {
                          // UNCOMMENT AND CHANGE NAVIGATOR TO OPEN THE 'ADD WORK' PAGE
                                    
                          // Navigator.push(
                          //   context, 
                          //   MaterialPageRoute(builder: (context) => const HomePage())
                          // );
                          Navigator.of(context).pop(); // Close the modal
                        }, 
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(const Color.fromRGBO(4, 187, 47, 1.0)),
                          foregroundColor: WidgetStateProperty.all(Colors.black),
                          textStyle: WidgetStateProperty.all(
                            const TextStyle(
                              color: Colors.black, 
                              fontSize: 16, 
                            ),
                          ),
                        ),
                        child: const Text('Confirm'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
    });
  }

  showInstructionsDialog(BuildContext context){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius:BorderRadius.circular(20.0)),
            child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: 320, 
              // minWidth: MediaQuery.of(context).size.width * 0.9
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center, // center horizontally
                  mainAxisAlignment: MainAxisAlignment.center, // center vertically
                  mainAxisSize: MainAxisSize.min, // take only the necessary height
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        text:"Tap the corners of the area.",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          color: Colors.black,
                          wordSpacing: 1
                        )
                      ),
                    ),
                    const SizedBox(height: 20),
                    // The image of the garden plot
                    Stack(
                      children: [
                        // Green outline of the plot
                        Container(
                          width: 300,
                          height: 150,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/garden-plot.png'),
                              fit: BoxFit.contain,
                            )
                          )
                        ),
                        // First tree icon
                        Positioned(
                          top: 55,
                          left: 50,
                          child: Image.asset(
                            'assets/images/Acacia.png',
                          )
                        ),
                        // Second tree icon
                        Positioned(
                          top: 20,
                          left: 130,
                          child: Image.asset(
                            'assets/images/Bamboo.png',
                          )
                        ),
                        // Third tree icon
                        Positioned(
                          top: 60,
                          left: 200,
                          child: Image.asset(
                            'assets/images/Evergreen.png',
                          )
                        ),
                        // Fourth tree icon
                        Positioned(
                          top: 100,
                          left: 120,
                          child: Image.asset(
                            'assets/images/Large-tree.png',
                          )
                        ),
                        Positioned(
                          top: 55,
                          left: 0,
                          child: PulseAnimation()
                        )
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity, // expand the button to take the full width
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Close the modal
                          showSecondInstructionsDialog(context); // Show the next instructions modal
                          // Future.delayed(Duration(milliseconds: 500), () {
                          //   _startAnimationSequence(); // ensure the widget for the modal is built before staring the animation
                          // });
                          //_startAnimationSequence(); // Start clockwise tap animation
                        }, 
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(const Color.fromRGBO(4, 187, 47, 1.0)),
                          foregroundColor: WidgetStateProperty.all(Colors.black),
                          textStyle: WidgetStateProperty.all(
                            const TextStyle(
                              color: Colors.black, 
                              fontSize: 16, 
                            ),
                          ),
                        ),
                        child: const Text('Next'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  showSecondInstructionsDialog(BuildContext context){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius:BorderRadius.circular(20.0)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxHeight: 320, 
                maxWidth: 400,
                // minWidth: MediaQuery.of(context).size.width * 0.9
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center, // center horizontally
                    mainAxisAlignment: MainAxisAlignment.center, // center vertically
                    mainAxisSize: MainAxisSize.min, // take only the necessary height
                    children: [
                      RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          text:"Place the points in clockwise or counterclockwise direction.",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            color: Colors.black,
                            wordSpacing: 1
                          )
                        ),
                      ),
                      const SizedBox(height: 20),
                      // The image of the garden plot
                      Stack(
                        clipBehavior: Clip.none, // Ensure no clipping
                        children: [
                          // Green outline of the plot
                          Container(
                            width: 300,
                            height: 150,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/garden-plot.png'),
                                fit: BoxFit.contain,
                              )
                            )
                          ),
                          // First tree icon
                          Positioned(
                            top: 55,
                            left: 50,
                            child: Image.asset(
                              'assets/images/Acacia.png',
                            )
                          ),
                          // Second tree icon
                          Positioned(
                            top: 20,
                            left: 130,
                            child: Image.asset(
                              'assets/images/Bamboo.png',
                            )
                          ),
                          // Third tree icon
                          Positioned(
                            top: 60,
                            left: 200,
                            child: Image.asset(
                              'assets/images/Evergreen.png',
                            )
                          ),
                          // Fourth tree icon
                          Positioned(
                            top: 100,
                            left: 120,
                            child: Image.asset(
                              'assets/images/Large-tree.png',
                            )
                          ),
                          Positioned(
                            top: 0,
                            left: 0,
                            child: SizedBox(
                              width: 300,
                              height: 200,
                              child: PulseSequenceAnimation()
                            )
                          )
                          // Positioned( // temporarily here for testing
                          //   top: 55,
                          //   left: 0,
                          //   child: Visibility(
                          //     visible: true, // Force visibility
                          //     child: PulseAnimation(),
                          //   ),
                          // ),
                          // Pulsating circles using the PulseAnimation component
                          // ...positions.asMap().entries.map((entry) {
                          //   int index = entry.key;
                          //   Offset position = entry.value;
                          //   // print('visibility in the map: ${_visibility[index]}');
                          //   // print('position in the map: $position');
                          //   // print('index is $index');
                          //   // print('position is $position');
                          //   // print('currently visible animation index shoukd be ${visibilityStates[index]}');

                      
                          //   return Positioned(
                          //     top: 55 + (index * 20.0), // position.dy
                          //     left: 0 + (index * 20.0),
                          //     child: Visibility(
                          //       visible: visibilityStates[index], // _visibility[index]
                          //       child: PulseAnimation(), 
                          //     ),
                          //   );
                          //   // return Positioned( // temporarily replace the animation with a container
                          //   //   top: position.dy,
                          //   //   left: position.dx,
                          //   //   child: Visibility(
                          //   //     visible: _visibility[index],
                          //   //     child: Container(
                          //   //       width: 30,
                          //   //       height: 30,
                          //   //       color: Colors.red,
                          //   //     ),
                          //   //   ),
                          //   // );
                          // }),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity, // expand the button to take the full width
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close the modal
                          }, 
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(const Color.fromRGBO(4, 187, 47, 1.0)),
                            foregroundColor: WidgetStateProperty.all(Colors.black),
                            textStyle: WidgetStateProperty.all(
                              const TextStyle(
                                color: Colors.black, 
                                fontSize: 16, 
                              ),
                            ),
                          ),
                          child: const Text('Got it'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      );
    }      
    );
  }

  // Initialize the ARSessionManager, ARObjectManager and ARAnchorManager
  void onARViewCreated(
    ARSessionManager arSessionManager,
    ARObjectManager arObjectManager,
    ARAnchorManager arAnchorManager,
    ARLocationManager arLocationManager) {
    this.arSessionManager = arSessionManager;
    this.arObjectManager = arObjectManager;
    this.arAnchorManager = arAnchorManager;

    this.arSessionManager.onInitialize(
          showFeaturePoints: false,
          showPlanes: true, //  highlight the detected planes in the AR scene
          // customPlaneTexturePath: "Images/triangle.png", //  display a custom texture on detected planes; photo not available
          showWorldOrigin: false,
          // handlePans: true, // TODO: edit anchor points by dragging
        );
    this.arObjectManager!.onInitialize();

    this.arSessionManager.onPlaneOrPointTap = onPlaneOrPointTapped; // handle taps on detected planes or points
    this.arObjectManager!.onNodeTap = onNodeTapped; // handle taps on 3D models
    this.arSessionManager.onPlaneDetected = (int planeCount) {
      if (planeCount > 0) {
        // Display the modal with instructions on how to measure the area
        showInstructionsDialog(context);
        // Ensure that the modal only shows once by running an empty function
        this.arSessionManager.onPlaneDetected = (int planeCount) {};
      }
      
    };

    // DEBUG LINES
    // debugLineBetweenPoints();
  }

  // Remove all anchors and nodes from the AR scene
  Future<void> onRemoveEverything() async {
    /*nodes.forEach((node) {
      this.arObjectManager.removeNode(node);
    });*/
    anchors.forEach((anchor) {
      this.arAnchorManager!.removeAnchor(anchor);
    });
    anchors = [];
    anchorPositions = [];
  }

  // Initialize the sound effect for placing an anchor point in the scene
  Future<void> initAudio() async {
    try {
      audioDuration = await audioPlayer.setAudioSource(AudioSource.uri(Uri.parse('asset:///assets/sounds/anchor-placement.mp3')),
      initialPosition: Duration.zero, preload: true) ?? Duration.zero; // set the sound effect and add a fallback value
    } catch(e) {
      print("Error loading sound effect: $e");
      audioDuration = Duration.zero; // fallback value in case of an error
    }
  }

  // Print the number of nodes tapped in the AR scene; not significant for the rest of the code
  Future<void> onNodeTapped(List<String> nodes) async {
    var number = nodes.length;
    print("Tapped $number node(s)");
    // assert(arSessionManager != null, "arSessionManager is not initialized.");
    // arSessionManager.onError("Tapped $number node(s)");
    // if (this.arSessionManager != null) {
    //   this.arSessionManager.onError("Tapped $number node(s)");
    // } else {
    //   print("arSessionManager is not initialized.");
    // }
  }

  Future<void> onPlaneOrPointTapped(
      List<ARHitTestResult> hitTestResults) async {
    // Filter hitTestResults to find the first plane result
    var singleHitTestResult = hitTestResults.firstWhere(
        (hitTestResult) => hitTestResult.type == ARHitTestResultType.plane);
    // Ensure that nodes are placed only on detected planes
    if (singleHitTestResult != null) {
      // Create a new anchor
      var newAnchor =
          ARPlaneAnchor(transformation: singleHitTestResult.worldTransform);
      bool? didAddAnchor = await this.arAnchorManager!.addAnchor(newAnchor);
      if (didAddAnchor!) {
        try {
          await audioPlayer.play(); // play sound effect before the 3D model has loaded
          await audioPlayer.seek(Duration.zero); // reset the audio position to the start
        } catch(e) {
          print("Error playing sound effect: $e");
        }
        print("Adding Node to Scene"); 
        this.anchors.add(newAnchor); // add the anchor to the scene
        // drawPolygon(); // add lines between the anchor points
        // Fetch the position of the anchor
        vector.Vector3 position = vector.Vector3(
            singleHitTestResult.worldTransform[12],
            0.0, // Set Y to 0.0 for a flat plane
            singleHitTestResult.worldTransform[14]);
        anchorPositions.add(position);

        // Add node to anchor
        var newNode = ARNode(
            type: NodeType.webGLB,
            uri:
                // "package:industry_project/assets/heart_emoji.glb",
                // "https://github.com/KhronosGroup/glTF-Sample-Assets/tree/main/Models/Avocado/glTF-Binary/Avocado.glb",
                "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/Avocado/glTF-Binary/Avocado.glb",
            scale: vector.Vector3(1.0, 1.0, 1.0), // 3D model scale
            position: vector.Vector3(0.0, 0.0, 0.0), // 3D model position
            rotation: vector.Vector4(1.0, 0.0, 0.0, 0.0)); // 3D model rotation
        bool? didAddNodeToAnchor =
            await this.arObjectManager!.addNode(newNode, planeAnchor: newAnchor);
        if (didAddNodeToAnchor!) {
          this.nodes.add(newNode);
        } else {
          print("Adding Node to Anchor failed");
        }
      } else {
        print("Adding Anchor failed");
      }
      /*
      // To add a node to the tapped position without creating an anchor, use the following code (Please mind: the function onRemoveEverything has to be adapted accordingly!):
      var newNode = ARNode(
          type: NodeType.localGLTF2,
          uri: "Models/Chicken_01/Chicken_01.gltf",
          scale: Vector3(0.2, 0.2, 0.2),
          transformation: singleHitTestResult.worldTransform);
      bool didAddWebNode = await this.arObjectManager.addNode(newNode);
      if (didAddWebNode) {
        this.nodes.add(newNode);
      }*/
    }
  }

  // THE IMPLEMENTATION IS COMMENTED OUT
  // void drawPolygon() async {
  //   // // Use the vertices to calculate the polygon edges
  //   // for (int i = 0; i < anchorPositions.length; i++) {
  //   //   final start = anchorPositions[i];
  //   //   final end = anchorPositions[(i + 1) % anchorPositions.length]; // Loop back to the first vertex

  //   //   // addLineBetweenPoints(start, end);
  //   // }

  //   // Connect the last point to the first to complete the polygon
  //   if (anchorPositions.length < 3) {
  //     print("Not enough anchor points to draw a polygon.");
  //     return;
  //   }

  //   // Calculate the plane size based on the bounding box of the points
  //   double minX = anchorPositions.map((v) => v.x).reduce((a, b) => a < b ? a : b);
  //   double maxX = anchorPositions.map((v) => v.x).reduce((a, b) => a > b ? a : b);
  //   double minZ = anchorPositions.map((v) => v.z).reduce((a, b) => a < b ? a : b);
  //   double maxZ = anchorPositions.map((v) => v.z).reduce((a, b) => a > b ? a : b);

  //   double width = maxX - minX;
  //   double height = maxZ - minZ;

  //   // Center position of the plane
  //   double centerX = (maxX + minX) / 2;
  //   double centerZ = (maxZ + minZ) / 2;

  //   final planeMaterial = PlayxMaterial.asset(
  //     "assets/textures/lit.filmat",
  //   );

  //   // Create the plane
  //   Plane plane = Plane(
  //     id: 1, // ID to uniquely identify the plane
  //     size: PlayxSize.all(2.0),
  //     centerPosition: PlayxPosition(x: centerX, y: 0, z: centerZ),
  //     // normal: PlayxVector(x: 0, y: 1, z: 0), // Plane is horizontal
  //     material: planeMaterial,
  //   );

  //   // final lineNode = ARNode(
  //   //   type: NodeType., // localGLTF2
  //   //   uri: "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/blob/main/Models/GlassVaseFlowers/glTF-Binary/GlassVaseFlowers.glb", // "assets/models/scene.gltf"
  //   //   scale: vector.Vector3(0.01, length / 2, 0.01), // Scale: radius = 0.01, height = half of length
  //   //   position: midPoint,
  //   //   rotation: rotation,
  //   // );

  //   // Add the line to the AR scene
  //   // final didAddNode = await arObjectManager.addNode(lineNode);
  //   // if (didAddNode != null) {
  //   //   nodes.add(lineNode); // Keep track of the added line
  //   // } else {
  //   //   print("Failed to add line node");
  //   // }
  // }

  // IMPLEMENTATION COMMENTED OUT
  void addLineBetweenPoints(vector.Vector3 start, vector.Vector3 end) async {
    if (start == end) {
      print("Skipping zero-length line between identical points: $start and $end");
      return; 
    }
    print("Adding line between Point A: $start and Point B: $end");

    // Set Y-coordinate to 0 for a flat plane
    start.y = 0.0;
    end.y = 0.0;

    // Calculate the midpoint between start and end
    final midPoint = vector.Vector3(
      (start.x + end.x) / 2,
      0.0,
      (start.z + end.z) / 2,
    );

    // Calculate the direction vector
    // final direction = vector.Vector3(end.x - start.x, 0.0, end.z - start.z);
    final direction = end - start;
    final length = direction.length; // Get the length of the line
    final normalizedDirection = direction.normalized();

    // Calculate the rotation quaternion to align the cylinder/line with the direction
    // final rotationQuaternion = vector.Quaternion.fromTwoVectors(vector.Vector3(0, 1, 0), normalizedDirection);
    // final rotationQuaternion = vector.Quaternion.fromTwoVectors(
    //   vector.Vector3(0, 0, 1), // Align with Blender's 'up' axis which is the z-axis
    //   vector.Vector3(normalizedDirection.x, 0, normalizedDirection.z) // Flattened direction vector
    // );
    // // Convert Quaternion to Vector4
    // final rotation = vector.Vector4(
    //   rotationQuaternion.x,
    //   rotationQuaternion.y,
    //   rotationQuaternion.z,
    //   rotationQuaternion.w,
    // );

    // Calculate the rotation angle around the Y-axis (flat plane alignment)
    final angle = math.atan2(normalizedDirection.z, normalizedDirection.x);

    final lineRotation = vector.Vector4(0.0, math.sin(angle / 2), 0.0, math.cos(angle / 2)); // Rotation around Y-axis

    // Corrective rotation to align Z-up to Y-up
    final correctiveRotation = vector.Vector4(0.7071, 0.0, 0.0, 0.7071); // 90 degrees around X-axis

    // Combine rotations (corrective rotation * line rotation)
    final rotation = multiplyQuaternions(correctiveRotation, lineRotation);

    // Convert the rotation into a quaternion
    // final rotation = vector.Vector4(0.0, math.sin(angle / 2), 0.0, math.cos(angle / 2));

    print("Midpoint: $midPoint");
    print("Direction: $normalizedDirection");
    print("Length: $length");
    print("Rotation Quaternion: $rotation");
    print("Angle: $angle (radians), ${angle * (180 / math.pi)} (degrees)");

    // Create a cylinder to represent the line
    // source for model: https://sketchfab.com/3d-models/cylinder-transparent-tall-artistic-reference-fc47102c6e0745dba4c1b541d08bc89a
    final lineNode = ARNode(
      type: NodeType.webGLB, // localGLTF2
      uri: "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/blob/main/Models/GlassVaseFlowers/glTF-Binary/GlassVaseFlowers.glb", // "assets/models/scene.gltf"
      scale: vector.Vector3(0.01, length / 2, 0.01), // Scale: radius = 0.01, height = half of length
      position: midPoint,
      rotation: rotation,
    );

    // Add the line to the AR scene
    final didAddNode = await arObjectManager.addNode(lineNode);
    if (didAddNode != null) {
      nodes.add(lineNode); // Keep track of the added line
    } else {
      print("Failed to add line node");
    }
    
  }

  // IMPLEMENTATION COMMENTED OUT
  vector.Vector4 multiplyQuaternions(vector.Vector4 q1, vector.Vector4 q2) {
    final x1 = q1.x, y1 = q1.y, z1 = q1.z, w1 = q1.w;
    final x2 = q2.x, y2 = q2.y, z2 = q2.z, w2 = q2.w;

    return vector.Vector4(
      w1 * x2 + x1 * w2 + y1 * z2 - z1 * y2, // x
      w1 * y2 - x1 * z2 + y1 * w2 + z1 * x2, // y
      w1 * z2 + x1 * y2 - y1 * x2 + z1 * w2, // z
      w1 * w2 - x1 * x2 - y1 * y2 - z1 * z2  // w
    );
  }

  // IMPLEMENTATION COMMENTED OUT
  void debugLineBetweenPoints() async {
    // Define two sets of start and end points for the lines
    final startA = vector.Vector3(0.0, 0.0, 0.0); // Line 1 Start
    // final endA = vector.Vector3(1.0, 0.0, 1.0);   // Line 1 End

    // final startB = vector.Vector3(-1.0, 0.0, 0.3); // Line 2 Start
    // final endB = vector.Vector3(-1.0, 0.0, 1.0);  // Line 2 End

    // Define a larger rotation around the X-axis
    final angleInRadians = 10 * 3.141592653589793 / 180.0; // Convert degrees to radians
    final sinHalfAngle = math.sin(angleInRadians / 2);
    final cosHalfAngle = math.cos(angleInRadians / 2);
    final rotationA = vector.Vector4(sinHalfAngle, 0.0, 0.0, cosHalfAngle);
    final testRotation = vector.Vector4(0.0, 0.259, 0.0, 0.966);
    // final rotationB = vector.Vector4(0.0, 0.0, 0.0, 0.0); 

    final lineNodeA = ARNode(
      type: NodeType.webGLB, // localGLTF2
      uri: "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/GlassVaseFlowers/glTF-Binary/GlassVaseFlowers.glb", // "assets/models/scene.gltf"
      scale: vector.Vector3(0.1, 0.4, 0.1), // Scale: radius = 0.01, height = half of length
      position: startA,
      rotation: testRotation,
    );

    // final lineNodeB = ARNode(
    //   type: NodeType.localGLTF2,
    //   uri: "assets/models/scene.gltf",
    //   scale: vector.Vector3(0.01, 1.00, 0.01), // Scale: radius = 0.01, height = half of length
    //   position: startB,
    //   rotation: rotationB,
    // );

    // Add the lines to the AR scene
    final didAddNodeA = await arObjectManager.addNode(lineNodeA);
    if (didAddNodeA != null) {
      nodes.add(lineNodeA); // Keep track of the added line
    } else {
      print("Failed to add line node A");
    }

    // final didAddNodeB = await arObjectManager.addNode(lineNodeB);
    // if (didAddNodeB != null) {
    //   nodes.add(lineNodeB); // Keep track of the added line
    // } else {
    //   print("Failed to add line node B");
    // }
  }

  // Calculate polygon area
  void calculatePolygonArea() {
    if (anchorPositions.length < 3) {
      print("At least 3 points are needed to calculate the area!");
      return;
    }
    print("Anchor positions:");
    for (var pos in anchorPositions) {
      print("x: ${pos.x}, z: ${pos.z}");
    }
    // calculate the area
    double area = _calculateShoelaceArea(anchorPositions);
    print("Polygon Area: $area square units");
    // open the modal for displaying the area
    showModalDialog(context, area);
  }
  // Calculate the area of a polygon using the Shoelace formula
  // theorem: https://www.theoremoftheday.org/GeometryAndTrigonometry/Shoelace/TotDShoelace.pdf 
  // formula usage in code: https://rosettacode.org/wiki/Shoelace_formula_for_polygonal_area 
  double _calculateShoelaceArea(List<vector.Vector3> points) {
    double sum1 = 0.0;
    double sum2 = 0.0;
    for (int i=0; i < points.length; i++) {
      vector.Vector3 current = points[i];
      vector.Vector3 next = points[(i+1) % points.length]; // Wrap to the first point

      sum1 += current.x * next.z; // Use x and z for a flat plane
      sum2 += current.z * next.x;
    }
    return (sum1 - sum2).abs() * 0.5;
  }
}