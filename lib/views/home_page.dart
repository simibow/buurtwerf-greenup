// All rights reserved

import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/components/map_viewer.dart';
import 'package:industry_project/components/plant_row.dart';
import 'package:industry_project/components/statistic_card.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:industry_project/views/add_work_page.dart';
import 'package:industry_project/views/map_page.dart';
import 'package:industry_project/views/ar_measurement.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final AppDelegate _appDelegate = AppDelegate.getInstance();

  /// Boolean value notifier to check if the data is loaded
  final ValueNotifier<bool> _isLoaded = ValueNotifier<bool>(false);

  /// List of work points
  ValueNotifier<List<WorkDto>> _workPointList =
      ValueNotifier<List<WorkDto>>([]);

  Future<void> _getWorkPoints() async {
    setState(() {
      _isLoaded.value = false;
    });
    var oldList = _workPointList.value;
    setState(() {
      _workPointList = ValueNotifier<List<WorkDto>>([]);
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _workPointList = ValueNotifier<List<WorkDto>>(oldList);
      _isLoaded.value = true;
    });
  }

  @override
  void initState() {
    super.initState();

    /// Add listener to the appearanceNotifier to update the UI when the theme is switched
    _appDelegate.appearanceNotifier.addListener(() {
      setState(() {});
    });

    /// Add listener to the isLoaded value notifier to update the map when the data is loaded
    _isLoaded.addListener(() {
      setState(() {});
    });

    /// Add listener to the workPointList value notifier to update the map when the data is loaded
    _workPointList.addListener(() {
      setState(() {});
    });
    _getWorkPoints();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _appDelegate.getColor("Background"),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: AutoScaleAnimatedColumn(
            items: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AutoText(
                        "Hello !",
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                      ThemeSwitcher(
                        style: ThemeSwitcherStyle.icons,
                        lightIconColor: Colors.white,
                      ),
                    ],
                  ),
                  AutoText(
                    "You’ve got this !",
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Figtree",
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SpacedColumn(
                    spacing: 8,
                    children: [
                      StatisticCard(
                          title: "🔢 Tiles removed",
                          color: _appDelegate.getColor("Light"),
                          child: Center(
                              child: AutoText(
                            "100 tiles removed",
                            fontSize: MediaQuery.of(context).size.width * 0.038,
                          ))),
                      StatisticCard(
                        title: "📏 m2 Greened",
                        child: Center(
                          child: RoundedContainer(
                            color: _appDelegate.getColor("Dark"),
                            padding: MediaQuery.of(context).size.width * 0.037,
                            radius: 8,
                            child: AutoText(
                              "9 000",
                              textColor: Colors.white,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.038,
                            ),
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
                  setState(() {
                    _isLoaded.value = false;
                  });
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return AddWorkPage(
                      list: _workPointList,
                    );
                  })).then((value) {
                    _getWorkPoints();
                  });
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
                        onPressed: () {},
                      )
                    ],
                  ),
                  RoundedContainer(
                    height: 400,
                    color: _appDelegate.getColor("Light"),
                    child: _workPointList.value.isNotEmpty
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
                                textColor: Colors.grey.shade700.withOpacity(.8),
                                color: _appDelegate
                                    .getColor("Grey")
                                    .withOpacity(.8),
                                onPressed: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) {
                                    return MapPage(
                                      workPointList: _workPointList,
                                    );
                                  }));
                                },
                              ),
                            )
                          ])
                        : _isLoaded.value
                            ? const Center(child: AutoText("No works found 😓"))
                            : const Center(
                                child: AutoText("Map is loading...")),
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
                      page: _workPointList.value.isNotEmpty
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
                  // temporary button to the AR measurement page
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => ARMeasurement())
                      );
                    }, 
                    child: const Text('AR measurement')
                  )

                ],
              )
            ],
          ),
        ),
      )),
    );
  }
}
