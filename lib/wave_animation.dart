import 'package:flutter/material.dart';
import 'package:industry_project/main.dart';

// This animation displays bars indicating that the microphone is actively listening

class WaveformAni extends StatefulWidget {
  const WaveformAni(
      {super.key, required this.duration, required this.isPlaying});

  final int
      duration; // used to calculate the duration of the animation of each waveform bar
  final bool isPlaying; // tracks if the microphone is listening to the user

  @override
  State<WaveformAni> createState() => WaveformAniState();
}

class WaveformAniState extends State<WaveformAni>
    with SingleTickerProviderStateMixin {
  late Animation<double> animation;
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
        duration: Duration(milliseconds: widget.duration), vsync: this);
    final curvedAnimation =
        CurvedAnimation(parent: animationController, curve: Curves.decelerate);

    animation = Tween<double>(begin: 0, end: 100).animate(curvedAnimation)
      ..addListener(() {
        setState(() {});
      });

    // Start the animation if `isPlaying` is true at the start
    if (widget.isPlaying) {
      animationController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(WaveformAni oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying) {
      if (widget.isPlaying) {
        animationController.repeat(reverse: true); // Resume animation
      } else {
        animationController.stop(); // Pause the animation
      }
    }
  }

  @override
  void dispose() {
    animationController.dispose(); // Clean up the animation controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1A863F).withOpacity(0.5),
            const Color(0xFF1A863F).withOpacity(0.7),
            darkGreen,
            const Color(0xFF1A863F).withOpacity(0.7),
            const Color(0xFF1A863F).withOpacity(0.5),
          ],
          stops: const [0, 0.2, 0.5, 0.8, 1.0],
        ),
      ),
      height: animation.value,
    );
  }
}

// to be displayed in the Speech to text page
class SpeechVisualizer extends StatelessWidget {
  final List<int> duration = [900, 700, 600, 800, 500];

  final bool isPlaying; // determines if microphone is working at the moment
  SpeechVisualizer({super.key, required this.isPlaying});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 50.0, right: 50.0),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List<Widget>.generate(
              8,
              (index) => WaveformAni(
                    duration: duration[index % 5],
                    isPlaying: isPlaying,
                  ))),
    );
  }
}
