import 'package:flutter/material.dart';

class PulseAnimation extends StatefulWidget {
  @override
  _PulseAnimationState createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  // init the animations for the scale of the circle and its opacity
  //late Animation<double> _sizeAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2), // Full animation duration
    ); 

    // _sizeAnimation = TweenSequence([
    //   TweenSequenceItem(tween: Tween(begin: 20.0, end: 15.0), weight: 10), // Shrinks
    //   TweenSequenceItem(tween: Tween(begin: 15.0, end: 50.0), weight: 65), // Expands
    //   TweenSequenceItem(tween: Tween(begin: 50.0, end: 20.0), weight: 25), // Resets
    // ]).animate(CurvedAnimation(
    //   parent: _controller,
    //   curve: Curves.easeInOut,
    // ));

    // _opacityAnimation = TweenSequence([
    //   TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 50), // Solid color
    //   TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 25), // Fade away
    //   TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.0), weight: 25), // Transparent
    // ]).animate(CurvedAnimation(
    //   parent: _controller,
    //   curve: Curves.easeInOut,
    // ));

    _scaleAnimation = Tween<double>(begin: 0.4, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.ease),
    );

    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.repeat(); // Repeats indefinitely
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
          // return Transform.scale(
         //   scale: _sizeAnimation.value, // Scale the circle around its central point
          return Stack(
            alignment: Alignment.center, // Center the circle growth
            children: [
              FadeTransition(
                opacity: _opacityAnimation,
                child: _buildCircle(20, 0.4, _scaleAnimation),
              ),
              // FadeTransition(
              //   opacity: _opacityAnimation,
              //   child: Container(
              //     width: _sizeAnimation.value,
              //     height: _sizeAnimation.value,
              //     decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       gradient: RadialGradient(
              //         colors: [
              //           Colors.transparent,
              //           Colors.transparent,
              //           Colors.red.shade400,
              //         ],
              //         stops: [0.5, 0.8, 1.0],
              //       ),
              //     ),
              //   ),
              // )
            ]
          );
        },
      ),
    );
  }
}