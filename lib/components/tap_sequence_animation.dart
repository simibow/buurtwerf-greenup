import 'dart:async';
import 'package:flutter/material.dart';
// import the tap animation component
import 'tap_animation.dart';

class PulseSequenceAnimation extends StatefulWidget {
  @override
  _PulseSequenceAnimationState createState() => _PulseSequenceAnimationState();
}

class _PulseSequenceAnimationState extends State<PulseSequenceAnimation> {
  final List<Offset> positions = [ // positions for the tap animations in the instructions modal (second page)
    Offset(0, 55),
    Offset(120, 0),
    Offset(235, 60),
    Offset(115, 110),
  ];
  List<bool> visibilityStates = []; // list of whether each animation is visible or not
  int visibleAnimationIndex = 0; // track which tap animation is currently visible
  Timer? _timer; // init the timer

  void _startAnimationCycle() {
    _timer = Timer.periodic(Duration(milliseconds: 1500), (timer) {
      setState(() {
        // Update visibility states for the next animation
        visibleAnimationIndex = (visibleAnimationIndex + 1) % positions.length;
        visibilityStates = List.generate(positions.length, (index) => index == visibleAnimationIndex);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    visibilityStates = List.generate(positions.length, (_) => false); // fill the list with 'false' values
    visibilityStates[visibleAnimationIndex] = true; // make the first animation visible on start
    // init the animation sequence to prevent extended display of the first tap animation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimationCycle();
    });
    // _timer = Timer.periodic(Duration(seconds: 2), (timer) {
    //   setState(() {
    //     // if (!hasStarted) {
    //     //   hasStarted = true;
    //     //   return; // skip the first timer update since the first tap animation is already initialized
    //     // }
    //     visibilityStates = List.generate(positions.length, (index) => index == visibleAnimationIndex); // update the list with the visible animation
    //     visibleAnimationIndex = (visibleAnimationIndex + 1) % positions.length; // update the index
    //   });
    // });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: positions.asMap().entries.map((entry) {
        int index = entry.key;
        Offset position = entry.value;

        return Positioned(
          top: position.dy, // get the position of each circle from the 'positions' list
          left: position.dx,
          child: Visibility(
            visible: visibilityStates[index], // fetch the visibility status
            child: PulseAnimation(),
          ),
        );
      }).toList(),
    );
  }
}