import 'dart:async';
import 'package:flutter/material.dart';
// import the tap animation component
import 'tap_animation.dart';

class PulseSequenceAnimation extends StatefulWidget {
  const PulseSequenceAnimation({super.key});

  @override
  PulseSequenceAnimationState createState() => PulseSequenceAnimationState();
}

class PulseSequenceAnimationState extends State<PulseSequenceAnimation> {
  final List<Offset> positions = [ // positions for the tap animations in the instructions modal (second page)
    const Offset(0, 55),
    const Offset(120, 0),
    const Offset(235, 60),
    const Offset(115, 110),
  ];
  List<bool> visibilityStates = []; // list of whether each animation is visible or not
  int visibleAnimationIndex = 0; // track which tap animation is currently visible
  Timer? _timer; // init the timer

  void _startAnimationCycle() {
    _timer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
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
            child: const PulseAnimation(),
          ),
        );
      }).toList(),
    );
  }
}