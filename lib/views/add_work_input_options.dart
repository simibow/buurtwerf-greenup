// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/dto/work_dto.dart';
import 'package:industry_project/utils/app_colors.dart';
import 'package:industry_project/views/add_work_slider_page.dart';

class AddWorkInputOptions extends StatefulWidget {
  final ValueNotifier<List<WorkDto>> list;
  const AddWorkInputOptions({super.key, required this.list});

  @override
  State<AddWorkInputOptions> createState() => _AddWorkInputOptionsState();
}

class _AddWorkInputOptionsState extends State<AddWorkInputOptions> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();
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
            "methode".tr(context),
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
            child: AutoScaleAnimatedColumn(
              verticalSpacing: MediaQuery.of(context).size.height * 0.04,
              items: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Center(
                    child: AutoText("methode_description".tr(context)),
                  ),
                ),
                SpacedColumn(
                  spacing: 24,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          backgroundColor: Colors.orangeAccent,
                          content: AutoText(
                            "feature_not_available".tr(context),
                            textColor: Colors.white,
                          ),
                        ));
                      },
                      child: RoundedContainer(
                        width: 200,
                        height: 80,
                        color: AppColors.disable,
                        padding: 0,
                        margin: 0,
                        shadow: CustomShadows.regular,
                        child: Center(
                          child: AutoText(
                            "ar_measurement".tr(context),
                            textColor: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AddWorkSliderPage(
                                      list: widget.list,
                                    )));
                      },
                      child: RoundedContainer(
                        width: 200,
                        height: 80,
                        color: AppColors.lightGreen,
                        padding: 0,
                        margin: 0,
                        shadow: CustomShadows.regular,
                        child: Center(
                          child: AutoText(
                            "manual_input".tr(context),
                            textColor: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          backgroundColor: Colors.orangeAccent,
                          content: AutoText(
                            "feature_not_available".tr(context),
                            textColor: Colors.white,
                          ),
                        ));
                      },
                      child: RoundedContainer(
                        width: 200,
                        height: 80,
                        color: AppColors.disable,
                        padding: 0,
                        margin: 0,
                        shadow: CustomShadows.regular,
                        child: Center(
                          child: AutoText(
                            "speech_to_text".tr(context),
                            textColor: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
