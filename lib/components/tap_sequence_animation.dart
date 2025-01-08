import 'dart:async';
import 'package:flutter/material.dart';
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
  List<bool> visibilityStates = [];
  int visibleAnimationIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    visibilityStates = List.generate(positions.length, (_) => false);
    _timer = Timer.periodic(Duration(seconds: 2), (timer) {
      setState(() {
        visibilityStates = List.generate(positions.length, (index) => index == visibleAnimationIndex);
        visibleAnimationIndex = (visibleAnimationIndex + 1) % positions.length;
      });
    });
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
          top: position.dy,
          left: position.dx,
          child: Visibility(
            visible: visibilityStates[index],
            child: PulseAnimation(),
          ),
        );
      }).toList(),
    );
  }
}