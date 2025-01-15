// All rights reserved

import 'dart:math';

import 'package:camera/camera.dart';
import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/camera.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:industry_project/utils/app_colors.dart';

class AddWorkSliderPage extends StatefulWidget {
  final ValueNotifier<List<WorkDto>> list;

  const AddWorkSliderPage({super.key, required this.list});

  @override
  State<AddWorkSliderPage> createState() => _AddWorkSliderPageState();
}

class _AddWorkSliderPageState extends State<AddWorkSliderPage> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  double _numberOfTiles = 0;
  List<double> _randomList = [];

  List<CameraDescription> _cameras = [];

  Future<void> _getCamera() async {
    _cameras = await availableCameras();
  }

  @override
  void initState() {
    super.initState();
    _randomList = List.generate(20, (index) => Random().nextDouble() * 20);
    _getCamera();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.topLinearGradient, AppColors.bottomLinearGradient],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: _appDelegate.getColor("Background"),
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: AppColors.bottomLinearGradient,
          elevation: 0,
          title: AutoText(
            "number_of_tiles".tr(context),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios,
                color: _appDelegate.getColor("Text")),
          ),
        ),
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
                verticalSpacing: MediaQuery.of(context).size.height * 0.01,
                items: [
                  Center(
                    child: AutoText(
                      _numberOfTiles.toInt().toString(),
                      fontWeight: FontWeight.bold,
                      fontSize: 48,
                      textColor: _appDelegate.getColor("Dark"),
                    ),
                  ),
                  SizedBox(
                    width: 300,
                    height: MediaQuery.of(context).size.height * 0.46,
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        for (var i = 0; i < _numberOfTiles; i++)
                          Positioned(
                              bottom:
                                  i * MediaQuery.of(context).size.width * 0.028,
                              left: i == 0
                                  ? 75
                                  : i % 2 == 0
                                      ? 30 + _randomList[i]
                                      : 75 + _randomList[i],
                              child: Image.asset(
                                "assets/images/tile_removed.png",
                                width: 150,
                              ))
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Stack(
                        children: [
                          Positioned(
                            left: 25,
                            top: 6,
                            child: RoundedContainer(
                              width: MediaQuery.of(context).size.width - 48,
                              height: 48,
                              radius: 50,
                              color: _appDelegate.getColor("Dark"),
                              child: const SizedBox(),
                            ),
                          ),
                          SliderTheme(
                            data: SliderThemeData(
                              thumbColor: _appDelegate.getColor("Dark"),
                              trackShape: const RoundedRectSliderTrackShape(),
                              trackHeight: 36,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 15,
                              ),
                              rangeTrackShape:
                                  const RoundedRectRangeSliderTrackShape(),
                              activeTrackColor: AppColors.green,
                              inactiveTrackColor: AppColors.green,
                              overlayShape: const RoundSliderOverlayShape(
                                  overlayRadius: 30),
                            ),
                            child: Slider(
                              value: _numberOfTiles,
                              min: 0,
                              max: 20,
                              onChanged: (value) {
                                setState(() {
                                  _numberOfTiles = value.toInt().toDouble();
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      AutoText(
                        "area_greened".trWithArg(context, {
                          "area": (_numberOfTiles.toInt() * 0.09)
                              .toStringAsPrecision(2)
                        }),
                      ),
                      SizedBox(
                        height: 50,
                        child: Image.asset(
                          "assets/images/grass_area.png",
                          width: _numberOfTiles.toInt() *
                              MediaQuery.of(context).size.width *
                              0.008,
                        ),
                      ),
                    ],
                  ),
                  RoundedButton(
                    text: "add_information".tr(context),
                    color: _appDelegate.getColor("Dark"),
                    textColor: Colors.white,
                    shadow: CustomShadows.regular,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddWorkScreen(
                            cameras: _cameras,
                            tiles: _numberOfTiles.toInt(),
                          ),
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
