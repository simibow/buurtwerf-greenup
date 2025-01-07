// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/views/biodiversity_detail_page.dart';

class BiodiversityCard extends StatefulWidget {
  final String title;
  final String description;
  final int numberOfPlant;
  final List<ImageIcon> icons;
  final List<Map<String, int>> mostPlanted;
  final int crossAxisCount;
  const BiodiversityCard({
    super.key,
    required this.title,
    required this.numberOfPlant,
    required this.icons,
    required this.description,
    required this.mostPlanted,
    this.crossAxisCount = 2,
  });

  @override
  State<BiodiversityCard> createState() => _BiodiversityCardState();
}

class _BiodiversityCardState extends State<BiodiversityCard> {
  final _appDelegate = AppDelegate.getInstance();
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => BiodiversityDetailPage(
                        title: widget.title,
                        description: widget.description,
                        numberOfPlant: widget.numberOfPlant,
                        icons: widget.icons,
                        mostPlanted: widget.mostPlanted,
                        crossAxisCount: widget.crossAxisCount,
                      )));
        },
        child: RoundedContainer(
            color: _appDelegate.getColor("AppBar"),
            height: 150,
            width: MediaQuery.of(context).size.width - 16 * 2,
            shadow: CustomShadows.regular,
            child: Stack(
              children: [
                Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.25,
                    height: MediaQuery.of(context).size.width * 0.25,
                    child: Transform.rotate(
                      angle: 3.14 / 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _appDelegate.getColor("AppBar"),
                          border: Border.all(
                            color: _appDelegate.getColor("Dark"),
                            width: 2,
                          ),
                        ),
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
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
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        AutoText(
                          widget.title.toUpperCase(),
                          fontWeight: FontWeight.w500,
                          textColor: Colors.white,
                        ),
                        const Spacer(),
                      ],
                    ),
                    Column(
                      children: [
                        const Spacer(),
                        AutoText(
                          "${widget.numberOfPlant.toString()} plants",
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ],
                )
              ],
            )),
      ),
    );
  }
}
