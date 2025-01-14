// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:components_toolbox/utils/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/utils/app_colors.dart';
import 'package:industry_project/views/web/contact_web_page.dart';

class WebHomePage extends StatefulWidget {
  const WebHomePage({super.key});

  @override
  State<WebHomePage> createState() => _WebHomePageState();
}

class _WebHomePageState extends State<WebHomePage>
    with SingleTickerProviderStateMixin {
  final AppDelegate _appDelegate = AppDelegate.getInstance();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buutwert Project',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: CustomColors.dark),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: Container(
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
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: _appDelegate.getColor("Background"),
            toolbarHeight: 100,
            leadingWidth: 100,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                "assets/images/logo.png",
                width: 200,
                height: 200,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    TextButton(
                        onPressed: () {},
                        child: Text(
                          'Statistics',
                          style: TextStyle(
                              color: _appDelegate.getColor("Text"),
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.02),
                        )),
                    TextButton(
                        onPressed: () {},
                        child: Text(
                          'Map',
                          style: TextStyle(
                              color: _appDelegate.getColor("Text"),
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.02),
                        )),
                    TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ContactWebPage()));
                        },
                        child: Text(
                          'Contact',
                          style: TextStyle(
                              color: _appDelegate.getColor("Text"),
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.02),
                        )),
                  ],
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: double.infinity,
                  height: 70,
                  color: _appDelegate.getColor("Dark"),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: AutoText(
                              'Keep an eye on future work by downloading the app',
                              textColor: Colors.white,
                              fontSize: 32),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            height: MediaQuery.of(context).size.width * 0.1,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Image.asset(
                                "assets/images/logo.png",
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Image.asset(
                          "images/app-store.png",
                          width: MediaQuery.of(context).size.width * 0.07,
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Image.asset(
                          "images/google-play.png",
                          width: MediaQuery.of(context).size.width * 0.07,
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  color: Colors.red,
                  height: 500,
                  width: double.infinity,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: AutoScaleAnimatedColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    items: [
                      const AutoText(
                        "Some Statistics",
                        fontSize: 96,
                        fontWeight: FontWeight.bold,
                      ),
                      const AutoText(
                        "Overall work",
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                "assets/images/tile_removed.png",
                                width: 450,
                              ),
                              Positioned(
                                top: 100,
                                child: AutoText(
                                  "nb_tiles".trWithArg(
                                    context,
                                    {"tiles": "207"},
                                  ),
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                  textColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                "assets/images/grass_area.png",
                                width: 450,
                              ),
                              const Positioned(
                                top: 150,
                                child: AutoText(
                                  "18.63 m²",
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                  textColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AutoText("Plants datas",
                              fontSize: 48, fontWeight: FontWeight.bold),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SpacedColumn(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const AutoText(
                                    "Total plants",
                                    fontSize: 32,
                                  ),
                                  Image.asset("assets/images/top_plant.png"),
                                ],
                              ),
                              SpacedColumn(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const AutoText(
                                    "Most planted flower",
                                    fontSize: 32,
                                  ),
                                  Image.asset("assets/images/most_planted.png"),
                                ],
                              ),
                              SpacedColumn(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const AutoText(
                                    "Plant types overview",
                                    fontSize: 32,
                                  ),
                                  Image.asset(
                                      "assets/images/plant_overview.png"),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 140,
                  width: double.infinity,
                  color: _appDelegate.getColor("Dark"),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        const AutoText(
                          "For further informations, do not hesitate to contact us !",
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          textColor: Colors.white,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const ContactWebPage()));
                          },
                          child: Container(
                            height: 80,
                            width: 215,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.topLinearGradient,
                                  AppColors.bottomLinearGradient
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: const Center(
                              child: AutoText(
                                "Contact",
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
