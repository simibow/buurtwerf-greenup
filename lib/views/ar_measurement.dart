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
import 'package:vector_math/vector_math_64.dart';
import 'dart:math';

// based on example code from the plugin's git: https://github.com/CariusLars/ar_flutter_plugin/blob/main/example/lib/examples/objectsonplanesexample.dart
// 3D model of avocado from: https://github.com/KhronosGroup/glTF-Sample-Assets

class ARMeasurement extends StatefulWidget {
  @override
  _ARMeasurementState createState() => _ARMeasurementState();
}

class _ARMeasurementState extends State<ARMeasurement> {
  late ARSessionManager arSessionManager;
  late ARObjectManager arObjectManager;
  ARAnchorManager? arAnchorManager;

  List<ARNode> nodes = [];
  List<ARAnchor> anchors = [];
  List<Vector3> anchorPositions = [];

  @override
  void dispose() {
    super.dispose();
    arSessionManager.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Anchors & Objects on Planes'),
        ),
        body: Container(
            child: Stack(children: [
          ARView(
            onARViewCreated: onARViewCreated,
            planeDetectionConfig: PlaneDetectionConfig.horizontalAndVertical,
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
          showPlanes: true,
          customPlaneTexturePath: "Images/triangle.png",
          showWorldOrigin: true,
        );
    this.arObjectManager!.onInitialize();

    this.arSessionManager.onPlaneOrPointTap = onPlaneOrPointTapped;
    this.arObjectManager!.onNodeTap = onNodeTapped;
  }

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
    var singleHitTestResult = hitTestResults.firstWhere(
        (hitTestResult) => hitTestResult.type == ARHitTestResultType.plane);
    if (singleHitTestResult != null) {
      var newAnchor =
          ARPlaneAnchor(transformation: singleHitTestResult.worldTransform);
      bool? didAddAnchor = await this.arAnchorManager!.addAnchor(newAnchor);
      if (didAddAnchor!) {
        this.anchors.add(newAnchor);

        Vector3 position = Vector3(
            singleHitTestResult.worldTransform[12],
            0.0, // singleHitTestResult.worldTransform[13], Set Y to 0.0 for a flat plane
            singleHitTestResult.worldTransform[14]);
        anchorPositions.add(position);

        // Add node to anchor
        var newNode = ARNode(
            type: NodeType.webGLB,
            uri:
                // "package:industry_project/assets/heart_emoji.glb",
                // "https://github.com/KhronosGroup/glTF-Sample-Assets/tree/main/Models/Avocado/glTF-Binary/Avocado.glb",
                "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/Avocado/glTF-Binary/Avocado.glb",
            scale: Vector3(0.2, 0.2, 0.2),
            position: Vector3(0.0, 0.0, 0.0),
            rotation: Vector4(1.0, 0.0, 0.0, 0.0));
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
    double area = _calculateShoelaceArea(anchorPositions);
    print("Polygon Area: $area square units");
  }
  double _calculateShoelaceArea(List<Vector3> points) {
    double sum1 = 0.0;
    double sum2 = 0.0;
    for (int i=0; i < points.length; i++) {
      Vector3 current = points[i];
      Vector3 next = points[(i+1) % points.length]; // Wrap to the first point

      sum1 += current.x * next.z; // Use x and z for a flat plane
      sum2 += current.z * next.x;
    }
    return (sum1 - sum2).abs() * 0.5;
  }
}