// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/components/biodiversity_slice.dart';
import 'package:industry_project/utils/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class BiodiversityDetailPage extends StatefulWidget {
  final String title;
  final String description;
  final int numberOfPlant;
  final List<ImageIcon> icons;
  final List<Map<String, int>> mostPlanted;
  final int crossAxisCount;
  const BiodiversityDetailPage(
      {super.key,
      required this.title,
      required this.description,
      required this.numberOfPlant,
      required this.icons,
      required this.mostPlanted,
      required this.crossAxisCount});

  @override
  State<BiodiversityDetailPage> createState() => _BiodiversityDetailPageState();
}

class _BiodiversityDetailPageState extends State<BiodiversityDetailPage> {
  late List<_ChartData> data;
  late TooltipBehavior _tooltip;
  int max = -1;

  @override
  void initState() {
    data = widget.mostPlanted
        .map((e) => _ChartData(e.keys.first, e.values.first.toDouble()))
        .toList();
    data.sort((a, b) => b.y.compareTo(a.y));
    data = data.reversed.toList();
    _tooltip = TooltipBehavior(enable: true);
    setState(() {
      max = data[0].y.toInt() + 10;
    });
    super.initState();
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
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: AutoText(
            "biodiversity".tr(context),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        extendBodyBehindAppBar: true,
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
          )),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: SpacedColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AutoText(
                            widget.title,
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                          AutoText(
                            '${widget.numberOfPlant} plants',
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ],
                      ),
                      AutoText(widget.description),
                      const SizedBox(height: 16),
                      BiodiversitySlice(
                        icons: widget.icons,
                        crossAxisCount: widget.crossAxisCount,
                        size: MediaQuery.of(context).size.width * 0.4,
                      ),
                      const SizedBox(height: 16),
                      AutoText(
                        "most_planted".tr(context),
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                      ),
                      AutoText("number_unique_plant".tr(context)),
                      max == -1
                          ? Center(
                              child: CircularProgressIndicator(
                                color:
                                    AppDelegate.getInstance().getColor("Dark"),
                              ),
                            )
                          : SfCartesianChart(
                              primaryXAxis: const CategoryAxis(),
                              primaryYAxis: const NumericAxis(
                                  minimum: 0, maximum: 300, interval: 50),
                              tooltipBehavior: _tooltip,
                              series: <CartesianSeries<_ChartData, String>>[
                                  BarSeries<_ChartData, String>(
                                      width: 0.4,
                                      dataSource: data,
                                      xValueMapper: (_ChartData data, _) =>
                                          data.x,
                                      yValueMapper: (_ChartData data, _) =>
                                          data.y,
                                      name: 'Oxygen-rich',
                                      color: AppDelegate.getInstance()
                                          .getColor("AppBar"))
                                ])
                    ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChartData {
  _ChartData(this.x, this.y);

  final String x;
  final double y;
}
