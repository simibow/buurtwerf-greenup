# AddWorp page

## Overview
THis flutter application is linked to the home page and can be accessed with the click of a button after running the app. It captures photos and manage address and flower search functionalities. 

## Table of Contents
- [Installation](#installation)
- [Usage](#usage)
- [Code Structure](#code-structure)
- [Running Tests](#running-tests)
- [CI/CD](#cicd)
- [Contributing](#contributing)

## Features
- Photo capture 
- Photo Gallery import
- Address search 
- Plant search
- Permission Request (The code is there but not being used)

## Installation 
- Visual studio code
- Clone git repository 
- Run: flutter pub get 
- RunL flutter run 


## Dependoncies 
- camera: to accessing the device camera.

- permission_handler: To handle camera permissions.

- image_picker: to selecting images from the gallery/library.

## dependencies:
  camera: ^0.10.0
  permission_handler: ^10.0.0
  image_picker: ^0.8.7
  components_toolbox: ^1.0.0



## Funtionality and how it works 


### Camera Permission
(Currently not well implemented)
Permission Screen:

- [Flutter permission](https://pub.dev/packages/permission_handler)
(Currently not implemented)

Requests camera permission using permission_handler.

If granted, navigates to the photo-capturing screen.

final status = await Permission.camera.request();
if (status.isGranted) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => AddWorkScreen(cameras: widget.cameras, tiles: widget.tiles)),
  );
}

### Photo Capture and Gallery Import
- [Flutter capture photo](https://docs.flutter.dev/cookbook/plugins/picture-using-camera)

Capture Photos: Access the device camera to take pictures.

Gallery Import: Allows users to pick multiple images at once to upload.

final List<XFile> images = await _picker.pickMultiImage();
photos.addAll(images.map((e) => File(e.path)));



### Address Search

Searches and displays addresses as the user types.

void _runFilter(String enteredKeyword) {
  _filteredAddressData = enteredKeyword.isEmpty
      ? []
      : _allAddressData
          .where((data) => data.address.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
}

### Flower Search

Displays flower names.

const scientificNames = {
  "Rose": "Rosa",
  "Tulip": "Tulipa",
};
String _getScientificName(String flower) => scientificNames[flower] ?? "Unknown";

