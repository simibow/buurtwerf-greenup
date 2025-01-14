import 'package:flutter/material.dart';

class PulseAnimation extends StatefulWidget {
  const PulseAnimation({super.key});

  @override
  PulseAnimationState createState() => PulseAnimationState();
}

class PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  // init the animations for the scale of the circle and its opacity
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // Full animation duration
    ); 

    _scaleAnimation = Tween<double>(begin: 0.4, end: 1.1).animate( // start with a small circle and increase its scale
      CurvedAnimation(parent: _controller, curve: Curves.ease),
    );

    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate( // start with full opacity and become transparent
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.repeat(); // Repeats indefinitely
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // widget for creating the tap animation
  Widget _buildCircle(
    double radius, double opacity, Animation<double> scaleAnimation) {
    return ScaleTransition(
      scale: scaleAnimation,
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.red.shade400.withOpacity(opacity),
        ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center, // Center the circle
            children: [
              FadeTransition(
                opacity: _opacityAnimation,
                child: _buildCircle(20, 0.4, _scaleAnimation),
              ),
            ]
          );
        },
      ),
    );
  }
}