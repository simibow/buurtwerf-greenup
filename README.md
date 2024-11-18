# Video streaming duo app
This is our industry project.

## Features
The app offers several features such as:

### Speech to text tile removal
This feature allows the user to say out loud the amount of tiles that they want to add to the app (removed in real life). That number then is extracted from their speech and used to increment the total number of tiles. Currently it doesn't allow for subtracting, but that might not be useful anyway. To develop it further, it could also track the location of the user and log in the data for each house separately. There should also be a "start" and "finish" button to stop tracking for the particular location whenever the users are done. 
Unfortunately, this function doesn't allow for continous speech so you need to press a button whenever you want to log in new data ("Remove 5 tiles..") etc.


## Requirements

### To Run the App
Android: Version 12 or higher.

### To Build the App
IDE: An IDE, such as VS Code.
Flutter and Dart Extensions: Recommended for the IDE of choice.
Android: Android Studio for Android app building.
iOS: Xcode for iOS app building.

## Installation requirements

Prepare the Environment
Ensure you have Flutter installed along with the necessary IDE and platform-specific tools (Android Studio for Android, Xcode for iOS).

Run the App
Use the following commands to clean and retrieve dependencies:

flutter clean
flutter pub get
flutter run

## Dependencies used
Flutter will get you everything you need! Use flutter clean first, to remove all pre-existing dependencies. Then use flutter pub get to get all required dependencies for the app.

## Resources and references

