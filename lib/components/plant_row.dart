// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components/auto_text.dart';
import 'package:flutter/material.dart';

class PlantRow extends StatelessWidget {
  final String name;
  final String description;
  final String image;
  final int count;
  const PlantRow({
    super.key,
    required this.name,
    required this.image,
    required this.count,
    this.description = "",
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size.width * 0.1;
    return Row(
      mainAxisAlignment: description.isEmpty
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.start,
      children: [
        Image.asset(
          image,
          height: size,
          width: size,
          errorBuilder: (context, error, stackTrace) {
            return const AutoText("🌱");
          },
        ),
        description.isEmpty
            ? const SizedBox(
                width: 0,
              )
            : const SizedBox(
                width: 16,
              ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoText(
              name,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width * 0.04,
            ),
            description.isEmpty
                ? AutoText(
                    "Planted: ${count.toString()}",
                    fontSize: MediaQuery.of(context).size.width * 0.038,
                  )
                : AutoText(
                    description,
                    fontSize: MediaQuery.of(context).size.width * 0.038,
                  ),
          ],
        )
      ],
    );
  }
}
