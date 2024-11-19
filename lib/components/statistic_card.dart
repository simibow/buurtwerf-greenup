// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';

class StatisticCard extends StatefulWidget {
  final String title;
  final Widget child;
  final Color? color;
  final bool isAlone;
  const StatisticCard({
    super.key,
    required this.title,
    required this.child,
    this.color,
    this.isAlone = false,
  });

  @override
  State<StatisticCard> createState() => _StatisticCardState();
}

class _StatisticCardState extends State<StatisticCard> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size.height * 0.15;
    return RoundedContainer(
      color: widget.color ?? _appDelegate.getColor("Light"),
      padding: 16,
      radius: 24,
      height: widget.isAlone ? size * 2 + 8 : size,
      shadow: CustomShadows.regular,
      width: MediaQuery.of(context).size.width / 2 - 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AutoText(
            widget.title,
            fontSize: MediaQuery.of(context).size.width * 0.04,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 16),
          widget.child,
        ],
      ),
    );
  }
}
