import 'package:flutter/material.dart';
import 'dart:async';
// import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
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
// import 'home_page.dart';
// import 'dart:math';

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

  @override
  void dispose() {
    super.dispose();
    arSessionManager.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showInstructionsDialog(context); // display a modal with instructions
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Anchors & Objects on Planes'),
        ),
        body: Container(
            child: Stack(children: [
          ARView( // widget to render the AR scene
            onARViewCreated: onARViewCreated,
            planeDetectionConfig: PlaneDetectionConfig.horizontalAndVertical, // enables detection of both horizontal and vertical planes
          ),
          Align(
            alignment: FractionalOffset.bottomCenter,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton( // Remove all anchors
                    onPressed: onRemoveEverything,
                    child: Text("Remove Everything")
                  ),
                    ElevatedButton( // Calculate the polygon area formed by the anchors
                    onPressed: calculatePolygonArea,
                    child: Text("Calculate Area")
                  ),
                ]),
          )
        ])));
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
                        text:"Outline the area by placing points. Put the points in clockwise or counterclockwise direction.",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Colors.black,
                          wordSpacing: 1
                        )
                      ),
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
          customPlaneTexturePath: "Images/triangle.png", //  display a custom texture on detected planes; photo not available
          showWorldOrigin: true,
        );
    this.arObjectManager!.onInitialize();

    this.arSessionManager.onPlaneOrPointTap = onPlaneOrPointTapped; // handle taps on detected planes or points
    this.arObjectManager!.onNodeTap = onNodeTapped; // handle taps on 3D models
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
        this.anchors.add(newAnchor);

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