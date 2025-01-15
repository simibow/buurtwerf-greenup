// All rights reserved

//import 'dart:ffi';

import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:flutter/material.dart';
//import 'package:geocoding/geocoding.dart';
import 'package:industry_project/components/biodiversity_card.dart';
import 'package:industry_project/components/map_viewer.dart';
//import 'package:industry_project/components/plant_row.dart';
//import 'package:industry_project/components/statistic_card.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:industry_project/share_screen.dart';
import 'package:industry_project/utils/app_colors.dart';
import 'package:industry_project/views/add_work_input_options.dart';
import 'package:industry_project/views/history_page.dart';
//import 'package:industry_project/views/add_work_page.dart';
import 'package:industry_project/views/map_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:industry_project/views/history_page.dart';
import 'package:industry_project/views/map_page.dart';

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
  bool isDashboardLoaded = false; // track whether the datshboard info is fetched
  double totalArea = 0; // "18.63"
  int totalTiles = 0; // "207"

  /// List of work points
  ValueNotifier<List<WorkDto>> _workPointList =
      ValueNotifier<List<WorkDto>>([]);

  // Get the dashboard info from Firebase
  Future<void> getDashboardInfo() async {
    try {
      // make a snapshot of the dashboard collection
      // final QuerySnapshot dashboardSnapshot = await FirebaseFirestore.instance.collection('dashboard').get();

      // Extract data for the 'area' and 'tiles' documents
      final areaDoc = await FirebaseFirestore.instance.collection('dashboard').doc('area').get();
      final tilesDoc = await FirebaseFirestore.instance.collection('dashboard').doc('tiles').get();

      // Update the state with the retrieved values
      setState(() {
        totalArea = areaDoc['total_area'];
        totalTiles = tilesDoc['total_tiles'];
        isDashboardLoaded = true; // Data loading is complete
      });
    } catch (e) {
      debugPrint('Error fetching dashboard data: $e');
      setState(() {
        isDashboardLoaded = true; // Stop loading even if an error occurs
      });
    }
  }

  Future<void> _getWorkPoints() async {
    setState(() {
      _isLoaded.value = false;
    });
    // var oldList = _workPointList.value;
    // oldList.add(
    //     await _addWork("Van Beethovenlaan 70, 5654 ED Eindhoven, Nederland"));
    // oldList.add(
    //     await _addWork("Van Beethovenlaan 70, 5654 ED Eindhoven, Nederland"));
    // oldList.add(
    //     await _addWork("Jan Hollanderstraat 73, 5654 DR Eindhoven, Nederland"));
    // setState(() {
    //   _workPointList = ValueNotifier<List<WorkDto>>([]);
    // });
    // await Future.delayed(const Duration(seconds: 2));
    try {
      // Fetch plot data (work points) from Firebase
      final QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('plots').get();

      // Map the documents to WorkDto objects
      List<WorkDto> workPoints = snapshot.docs.map((doc) {
        return WorkDto.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();

      // Update the value notifier
      setState(() {
        _workPointList = ValueNotifier<List<WorkDto>>(workPoints);
        _isLoaded.value = true;
      });
    } catch (error) {
      debugPrint("Error fetching work points: $error");
      setState(() {
        _isLoaded.value = true;
      });
    }
    // setState(() {
    //   _workPointList = ValueNotifier<List<WorkDto>>(oldList);
    //   _isLoaded.value = true;
    // });
  }

  // Future<WorkDto> _addWork(String address) async {
  //   var loc = await locationFromAddress(address);
  //   return WorkDto(
  //     address: address,
  //     date: DateTime.now(),
  //     latitude: loc.first.latitude,
  //     longitude: loc.first.longitude,
  //     numberOfTiles: 22,
  //   );
  // }

  @override
  void initState() {
    super.initState();
    getDashboardInfo(); // get the dashboard data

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
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.topLinearGradient,
              AppColors.bottomLinearGradient
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
            child: SingleChildScrollView(
          child: AutoScaleAnimatedColumn(
            crossAxisAlignment: CrossAxisAlignment.start,
            verticalSpacing: 8,
            items: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoText(
                          "home_title".tr(context),
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                        CircleButton(
                            icon: Icons.share,
                            iconColor: Colors.white,
                            iconSize: 32,
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const ShareToSocials()));
                            })
                      ],
                    ),
                    AutoText(
                      "home_sub".tr(context),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Figtree",
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    "assets/images/stacked.png",
                    width: 200,
                    fit: BoxFit.fitWidth,
                  ),
                  SpacedColumn(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoText(
                            "$totalArea m²",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            textColor: _appDelegate.getColor("Dark"),
                          ),
                          const AutoText("greened",
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoText(
                            "nb_tiles"
                                .trWithArg(context, {"tiles": totalTiles}),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            textColor: _appDelegate.getColor("Dark"),
                          ),
                          const AutoText("removed",
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ],
                      ),
                    ],
                  )
                ],
              ),
              Center(
                child: RoundedButton(
                  text: "add_work".tr(context),
                  shadow: CustomShadows.regular,
                  textColor: Colors.white,
                  color: _appDelegate.getColor("Dark"),
                  onPressed: () {
                    setState(() {
                      _isLoaded.value = false;
                    });
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return AddWorkInputOptions(
                        list: _workPointList,
                      );
                    })).then((value) {
                      _getWorkPoints();
                    });
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SpacedColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                          text: "show_history".tr(context),
                          width: 120,
                          height: 24,
                          color: _appDelegate.getColor("AppBar"),
                          textColor: Colors.white,
                          shadow: CustomShadows.regular,
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const HistoryPage()));
                          },
                        )
                      ],
                    ),
                    SizedBox(
                      height: 400,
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
                                  textColor:
                                      Colors.grey.shade700.withOpacity(.8),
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
                              ? Center(
                                  child: AutoText("no_work_found".tr(context)))
                              : Center(
                                  child: AutoText("map_loading".tr(context))),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SpacedColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoText(
                      "biodiversity".tr(context),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    AutoText(
                      "more_plant_long".tr(context),
                    ),
                    BiodiversityCard(
                      title: "oxygen".tr(context),
                      description: "oxygen_description".tr(context),
                      numberOfPlant: 1222,
                      icons: [
                        ImageIcon(
                          const AssetImage("assets/icons/Evergreen.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Large Tree.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Acacia.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Bamboo.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                      ],
                      mostPlanted: const [
                        {"Oak": 299},
                        {"Birch": 263},
                        {"Pine": 210},
                        {"Spruce": 187},
                        {"Beach": 123},
                      ],
                    ),
                    BiodiversityCard(
                      title: "bee".tr(context),
                      description: "bee_description".tr(context),
                      numberOfPlant: 4737,
                      crossAxisCount: 3,
                      icons: [
                        ImageIcon(
                          const AssetImage("assets/icons/Sakura.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Natural Food.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Tulip.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Maple Leaf.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Cactus in Pot.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Oak Leaf.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                      ],
                      mostPlanted: const [
                        {"Sunflower": 299},
                        {"Lavender": 263},
                        {"Rosemary": 210},
                        {"Lavender": 187},
                        {"Rose": 123},
                      ],
                    ),
                    BiodiversityCard(
                      title: "edible".tr(context),
                      description: "edible_description".tr(context),
                      numberOfPlant: 234,
                      icons: [
                        ImageIcon(
                          const AssetImage("assets/icons/Cabbage.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Cucumber.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Broccoli.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                        ImageIcon(
                          const AssetImage("assets/icons/Tomato.png"),
                          color: _appDelegate.getColor("Dark"),
                        ),
                      ],
                      mostPlanted: const [
                        {"Tomato": 299},
                        {"Cucumber": 263},
                        {"Broccoli": 210},
                        {"Cabbage": 187},
                        {"Carrot": 123},
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                  ],
                ),
              )
            ],
          ),
        )),
      ),
    );
  }
}
