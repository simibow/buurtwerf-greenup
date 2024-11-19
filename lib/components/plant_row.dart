// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components/auto_text.dart';
import 'package:flutter/material.dart';

class PlantRow extends StatelessWidget {
  final String name;
  final String image;
  final int count;
  const PlantRow({
    super.key,
    required this.name,
    required this.image,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          image,
          height: 48,
          width: 48,
          errorBuilder: (context, error, stackTrace) {
            return const AutoText("🌱");
          },
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoText(
              name,
              fontWeight: FontWeight.bold,
            ),
            AutoText(
              "Planted: ${count.toString()}",
            ),
          ],
        ),
      ],
    );
  }
}
