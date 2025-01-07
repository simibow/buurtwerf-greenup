// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';

class BiodiversitySlice extends StatefulWidget {
  final List<ImageIcon> icons;
  final int crossAxisCount;
  final double? size;
  const BiodiversitySlice({
    super.key,
    required this.icons,
    required this.crossAxisCount,
    this.size,
  });

  @override
  State<BiodiversitySlice> createState() => _BiodiversitySliceState();
}

class _BiodiversitySliceState extends State<BiodiversitySlice> {
  final _appDelegate = AppDelegate.getInstance();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: widget.size ?? MediaQuery.of(context).size.width * 0.25,
        height: widget.size ?? MediaQuery.of(context).size.width * 0.25,
        child: Transform.rotate(
          angle: 3.14 / 4,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                color: _appDelegate.getColor("Dark"),
                width: 2,
              ),
            ),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: widget.crossAxisCount,
                mainAxisSpacing: widget.crossAxisCount == 2
                    ? 0
                    : widget.crossAxisCount <= 4
                        ? 24
                        : 8,
              ),
              itemCount: widget.icons.length,
              itemBuilder: (context, index) {
                return Transform.rotate(
                    angle: -3.14 / 4, child: widget.icons[index]);
              },
            ),
          ),
        ),
      ),
    );
  }
}
