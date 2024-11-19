// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/components/map_viewer.dart';
import 'package:industry_project/dto/work_dto.dart';

class MapPage extends StatefulWidget {
  final ValueNotifier<List<WorkDto>> workPointList;
  const MapPage({super.key, required this.workPointList});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _appDelegate.getColor("Background"),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: _appDelegate.getColor("Background").withOpacity(0.3),
        elevation: 0,
        title: const AutoText(
          "Map",
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        foregroundColor: _appDelegate.getColor("Text"),
        centerTitle: true,
      ),
      body: Center(
        child: MapViewer(workPointList: widget.workPointList),
      ),
    );
  }
}
