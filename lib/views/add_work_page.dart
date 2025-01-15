// All rights reserved

import 'package:components_toolbox/components_toolbox.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:industry_project/components/plant_row.dart';
import 'package:industry_project/dto/work_dto.dart';

class AddWorkPage extends StatefulWidget {
  final ValueNotifier<List<WorkDto>> list;
  const AddWorkPage({super.key, required this.list});

  @override
  State<AddWorkPage> createState() => _AddWorkPageState();
}

class _AddWorkPageState extends State<AddWorkPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final AppDelegate _appDelegate = AppDelegate.getInstance();
  final TextEditingController _numberOfTileController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<WorkDto> _addWork(String address) async {
    var loc = await locationFromAddress(address);
    final numberOfTiles = int.tryParse(_numberOfTileController.text) ?? 0;
    return WorkDto(
      address: address,
      time: DateTime.now().millisecondsSinceEpoch,
      area: numberOfTiles*0.09,
      latitude: loc.first.latitude,
      longitude: loc.first.longitude,
      numberOfTiles: numberOfTiles,
      images: ["https://images.squarespace-cdn.com/content/58aa4fc51e5b6ce697e5bf40/1562931739073-I9TEQFMCIUQUE4V4WNBY/House+-+dutch+gardens.jpg?format=1500w&content-type=image%2Fjpeg"],
      plants: ["Lavender", "Oak"]
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size.width * 0.38;
    return Scaffold(
      backgroundColor: _appDelegate.getColor("Background"),
      appBar: AppBar(
        backgroundColor: _appDelegate.getColor("Background"),
        title: const AutoText(
          "Add Work",
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon:
              Icon(Icons.arrow_back_ios, color: _appDelegate.getColor("Text")),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SpacedColumn(
            mainAxisSize: MainAxisSize.min,
            children: [
              RoundedContainer(
                color: _appDelegate.getColor("Light"),
                radius: 24,
                padding: 16,
                shadow: CustomShadows.regular,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AutoText(
                      "📸 Photo and address",
                      fontSize: 18,
                    ),
                    const Divider(
                      thickness: 2,
                    ),
                    Row(
                      children: [
                        RoundedButton(
                            text: "Upload photo",
                            height: 100,
                            width: size,
                            shadow: CustomShadows.regular,
                            onPressed: () {}),
                        const SizedBox(width: 16),
                        RoundedButton(
                            text: "Use camera",
                            height: 100,
                            width: size,
                            shadow: CustomShadows.regular,
                            onPressed: () {}),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      "Address",
                      controller: _addressController,
                    ),
                  ],
                ),
              ),
              RoundedContainer(
                color: _appDelegate.getColor("Light"),
                radius: 24,
                padding: 16,
                // width: double.infinity,
                shadow: CustomShadows.regular,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AutoText(
                      "ℹ️ Surface information",
                      fontSize: 18,
                    ),
                    const Divider(
                      thickness: 2,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    CustomTextField(
                      "Number of tiles removed",
                      controller: _numberOfTileController,
                      keyboardType: TextInputType.number,
                    ),
                    AutoText(
                        "Surface greened: ${((int.tryParse(_numberOfTileController.text) ?? 0) * 0.09).toStringAsPrecision(3)} m2"),
                  ],
                ),
              ),
              RoundedContainer(
                color: _appDelegate.getColor("Light"),
                radius: 24,
                padding: 16,
                // width: double.infinity,
                shadow: CustomShadows.regular,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AutoText(
                      "🌱 Plants information",
                      fontSize: 18,
                    ),
                    const Divider(
                      thickness: 2,
                    ),
                    ListView(
                      shrinkWrap: true,
                      children: const [
                        PlantRow(
                          name: "Margerite",
                          image: "assets/images/plant1.png",
                          count: 100,
                          description: "Description of the plant",
                        ),
                        PlantRow(
                          name: "Margerite",
                          image: "assets/images/plant1.png",
                          count: 100,
                          description: "Description of the plant",
                        ),
                        PlantRow(
                          name: "Margerite",
                          image: "assets/images/plant1.png",
                          count: 100,
                          description: "Description of the plant",
                        ),
                        PlantRow(
                          name: "Margerite",
                          image: "assets/images/plant1.png",
                          count: 100,
                          description: "Description of the plant",
                        )
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              RoundedButton(
                text: "Add new Work 🛠️",
                shadow: CustomShadows.regular,
                onPressed: () {
                  if (_addressController.text.isEmpty ||
                      _numberOfTileController.text.isEmpty) {
                    const snackBar = SnackBar(
                      content: Text('Please fill all the fields'),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    return;
                  }
                  _addWork(_addressController.text).then((value) {
                    widget.list.value.add(value);
                    widget.list.value = widget.list.value;
                  });
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
