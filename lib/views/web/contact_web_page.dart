// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:industry_project/utils/app_colors.dart';
import 'package:industry_project/views/web/web_home_page.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ContactWebPage extends StatefulWidget {
  const ContactWebPage({super.key});

  @override
  State<ContactWebPage> createState() => _ContactWebPageState();
}

class _ContactWebPageState extends State<ContactWebPage> {
  final AppDelegate _appDelegate = AppDelegate.getInstance();

  void launchURL(String url) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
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
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: _appDelegate.getColor("Background"),
          toolbarHeight: 100,
          leadingWidth: 100,
          leading: GestureDetector(
            onTap: () {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const WebHomePage()),
                  (route) => false);
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                "assets/images/logo.png",
                width: 200,
                height: 200,
              ),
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
                            fontSize: MediaQuery.of(context).size.width * 0.02),
                      )),
                  TextButton(
                      onPressed: () {},
                      child: Text(
                        'Map',
                        style: TextStyle(
                            color: _appDelegate.getColor("Text"),
                            fontSize: MediaQuery.of(context).size.width * 0.02),
                      )),
                  TextButton(
                      onPressed: () {},
                      child: Text(
                        'Contact',
                        style: TextStyle(
                            color: _appDelegate.getColor("Dark"),
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.width * 0.02),
                      )),
                ],
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: SpacedColumn(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    "https://scontent-ams4-1.xx.fbcdn.net/v/t39.30808-6/453250851_510936021594999_6734896129928692537_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=cc71e4&_nc_ohc=-_mt9ElYWTUQ7kNvgGtaV7Q&_nc_zt=23&_nc_ht=scontent-ams4-1.xx&_nc_gid=AjetB15ZQcwFG85ogLtdwdd&oh=00_AYAAFwB4bwEHMDau6-3tlEWZBFZJUvQm-NcOoDjkcRxkJg&oe=678C24FD",
                    height: 605,
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                  Image.asset(
                    "assets/images/radial_rect.png",
                    height: 605,
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                  Center(
                    child: SpacedColumn(
                      children: [
                        const Center(
                          child: AutoText(
                            "Go take a look to our facebook page !",
                            textColor: Colors.white,
                            fontSize: 64,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            launchURL("https://www.facebook.com/groenbennekel");
                          },
                          child: RoundedContainer(
                            color: AppColors.blue,
                            width: 500,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(
                                  "assets/images/groenbennekel.png",
                                  width: 110,
                                  height: 86,
                                ),
                                const Icon(
                                  Icons.facebook,
                                  color: Colors.white,
                                  size: 80,
                                ),
                                const AutoText(
                                  "Page",
                                  fontSize: 96,
                                  textColor: Colors.white,
                                  fontWeight: FontWeight.bold,
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    "https://scontent-ams2-1.xx.fbcdn.net/v/t39.30808-6/470471559_912209371022928_7387533744452253066_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=cc71e4&_nc_ohc=23rnBppqnH4Q7kNvgHRwX-D&_nc_zt=23&_nc_ht=scontent-ams2-1.xx&_nc_gid=AU3YDTI-jZlvpbO3muYkik_&oh=00_AYC2-vrknadTeWOzbLIJu-R3oIHcNXdv2GiwYVm-FcyiTA&oe=678C22C0",
                    height: 605,
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                  Image.asset(
                    "assets/images/radial_rect.png",
                    height: 605,
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                  Center(
                    child: SpacedColumn(
                      children: [
                        const SizedBox(
                          width: 720,
                          child: AutoText(
                            "Need more information, contact us on facebook !",
                            textColor: Colors.white,
                            fontSize: 64,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            launchURL("https://www.facebook.com/buurtwerf");
                          },
                          child: RoundedContainer(
                            color: AppColors.blue,
                            width: 500,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(
                                  "assets/images/buurtwerf.png",
                                  width: 110,
                                  height: 86,
                                ),
                                const Icon(
                                  Icons.facebook,
                                  color: Colors.white,
                                  size: 80,
                                ),
                                const AutoText(
                                  "Page",
                                  fontSize: 96,
                                  textColor: Colors.white,
                                  fontWeight: FontWeight.bold,
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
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
            ],
          ),
        ),
      ),
    );
  }
}
