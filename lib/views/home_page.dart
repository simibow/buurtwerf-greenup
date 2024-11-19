// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/components/map_viewer.dart';
import 'package:industry_project/components/plant_row.dart';
import 'package:industry_project/components/statistic_card.dart';
import 'package:industry_project/dto/work_dto.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  final ValueNotifier<bool> _isLoaded = ValueNotifier<bool>(false);
  List<WorkDto> _workPointList = [];

  Future<void> _getWorkPoints() async {
    await Future.delayed(const Duration(seconds: 1));
    // _workPointList = await WorkDto.fromJsonFile("works");
    setState(() {
      _isLoaded.value = true;
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    _getWorkPoints();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _appDelegate.getColor("Background"),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: SpacedColumn(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoText(
                    "Hello !",
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  AutoText(
                    "You’ve got this !",
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SpacedColumn(
                    spacing: 8,
                    children: [
                      const StatisticCard(
                          title: "🔢 Tiles removed",
                          child: Center(child: AutoText("YYY tiles removed"))),
                      StatisticCard(
                        title: "📏 m2 Greened",
                        child: Center(
                          child: RoundedContainer(
                            color: _appDelegate.getColor("Dark"),
                            padding: 16,
                            radius: 8,
                            child: const AutoText("ZZZ"),
                          ),
                        ),
                      ),
                    ],
                  ),
                  StatisticCard(
                    title: "🌹 Most planted",
                    isAlone: true,
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.22,
                      child: const SingleChildScrollView(
                        child: SpacedColumn(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            PlantRow(
                              name: "Margerite",
                              image: "assets/images/plant1.png",
                              count: 100,
                            ),
                            PlantRow(
                              name: "Margerite",
                              image: "assets/images/plant1.png",
                              count: 100,
                            ),
                            PlantRow(
                              name: "Margerite",
                              image: "assets/images/plant1.png",
                              count: 100,
                            ),
                            PlantRow(
                              name: "Margerite",
                              image: "assets/images/plant1.png",
                              count: 100,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              RoundedButton(
                text: "Add new Work 🛠️",
                shadow: CustomShadows.regular,
                onPressed: () {
                  print("Add new Work");
                  //await locationFromAddress
                },
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AutoText(
                        "Map",
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      RoundedButton(
                        text: "show history",
                        width: 120,
                        height: 24,
                        textColor: Colors.grey.shade700,
                        color: _appDelegate.getColor("Grey"),
                        onPressed: () {
                          print("show history");
                        },
                      )
                    ],
                  ),
                  RoundedContainer(
                    height: 400,
                    color: _appDelegate.getColor("Light"),
                    child: Loader(
                      value: _isLoaded,
                      icon: Icons.map,
                      page: _workPointList.isNotEmpty
                          ? Stack(children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: MapViewer(
                                  workPointList: _workPointList,
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: CircleButton(
                                  icon: Icons.open_in_full,
                                  textColor:
                                      Colors.grey.shade700.withOpacity(.8),
                                  color: _appDelegate
                                      .getColor("Grey")
                                      .withOpacity(.8),
                                  onPressed: () {
                                    print("Show all");
                                  },
                                ),
                              )
                            ])
                          : const Center(child: AutoText("No works found 😓")),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AutoText(
                    "History",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  RoundedContainer(
                    color: _appDelegate.getColor("AppBar"),
                    radius: 24,
                    border: Border.all(
                        color: _appDelegate.getColor("Dark"), width: 2),
                    child: const Center(
                      child: AutoText("TO DO: SLIDER"),
                    ),
                  ),
                  RoundedContainer(
                    height: 400,
                    color: _appDelegate.getColor("Light"),
                    child: Loader(
                      value: _isLoaded,
                      icon: Icons.map,
                      page: _workPointList.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: MapViewer(
                                workPointList: _workPointList,
                              ),
                            )
                          : const Center(
                              child: AutoText("No history found 😓 // TODO")),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      )),
    );
  }
}
