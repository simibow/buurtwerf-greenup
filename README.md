# Project Name

## Overview
This project is a Flutter application for the Buurtwerf volunteer organization. The app's main aim is to help volunteers helps track the number of tiles that are removed from the terraces of the houses in the Bennekel area of Eindhoven. 

## Features
- **Dashboard:** Shows all the tiles removed and the total area greened in the whole neighbourhood. 
- **Map:** Shows markers at all the greened plots on a map that is interactive. The users can search for an address with a search bar, click on a marker and get basic information about the plot or navigate to the page of an individual plot.
- **Biodiversity page:** Shows the impact of the plants in the neighbourhood. The page shows the total amount of plants, as well as the top planted plants with special properties like attracting bees, producing a lot of oxygen or being edible. Has to be connected to the database.  
- **History page:** Allows the user to filter the map per date to see what plots were greened up to that point. Allows the volunteers to see how the area has become greener over time. 
- **Share:** (Under developement) Allows the users to share milestones about the amount of tiles/area greened. Has to be connected to the database.
- **Add a work:** (Under developement) Allows the user to add a new plot to the map. Has to be connected to the database.
- **Plot detail page:** Shows details about the individual greened plot such as plants, images, date, tiles and area greened.
- **Tile input page (slider):** Allows the user to input the number of tiles with a slider. The area greened and amount of tiles are visualised in an engaging way.
- **Tile input page (speech to text):** Allows the user to input the number of tiles in a hands-free way by speech recognition technology.
- **Area measurement page (AR):** Allows the user to calculate the area and number of tiles without measuring it, with the help of AR technology and depth sensing.

## Table of Contents
- [Installation](#installation)
- [Usage](#usage)
- [Code Structure](#code-structure)
- [Running Tests](#running-tests)
- [CI/CD](#cicd)
- [Contributing](#contributing)

## Installation
### Prerequisites
- [Flutter](https://flutter.dev/docs/get-started/install)
- [Dart](https://dart.dev/get-dart)

### Steps
1. Clone the repository:
    ```sh
    git clone https://git.fhict.nl/I564152/industry-project.git
    ```
2. Navigate to the project directory:
    ```sh
    cd industry-project
    ```
3. Install dependencies:
    ```sh
    flutter pub get
    ```

## Usage
1. Run the app:
    ```sh
    flutter run
    ```

## Code Structure
The project is structured as follows:
```
industry-project/
├── lib/
│   ├── main.dart
│   ├── views/
│   │   ├── home_page.dart
│   │   ├── add_work_page.dart
│   │   └── ...
│   ├── components/
│   │   ├── plant_row.dart
│   │   └── ...
│   ├── dto/
│   │   ├── work_dto.dart
│   │   └── ...
│   └── ...
```

- **views**: Contains the different pages of the app.
- **components**: Contains the different components used in the app.
- **dto**: Contains the data transfer objects used in the app.
- **utils**: Contains utility functions used in the app.
- **main.dart**: The entry point of the app.

## Dependencies
- [components_toolbox](https://pub.dev/packages/components_toolbox)
- [flutter](https://pub.dev/packages/flutter)
- [flutter_map](https://pub.dev/packages/flutter_map)
- [latlong2](https://pub.dev/packages/latlong2)
- [geocoding](https://pub.dev/packages/geocoding)
- [speech_to_text](https://pub.dev/packages/speech_to_text)
- [permission_handler](https://pub.dev/packages/permission_handler)
- [syncfusion_flutter_charts](https://pub.dev/packages/syncfusion_flutter_charts)
- [syncfusion_flutter_sliders](https://pub.dev/packages/syncfusion_flutter_sliders)
- [translator](https://pub.dev/packages/translator)
- [share_plus](https://pub.dev/packages/share_plus)
- [path_provider](https://pub.dev/packages/path_provider)
- [ar_flutter_plugin_flutterflow](https://pub.dev/packages/ar_flutter_plugin_flutterflow)
- [just_audio](https://pub.dev/packages/just_audio)
- [intl](https://pub.dev/packages/intl)
- [firebase_core](https://pub.dev/packages/firebase_core)
- [cloud_firestore](https://pub.dev/packages/cloud_firestore)
- [url_launcher](https://pub.dev/packages/url_launcher)


## Running Tests
To run the tests, use the following command:
```sh
flutter test
```

## CI/CD
The CI/CD pipeline is configured to run on every push to the `develop` branch. The configuration file is located at `.gitlab-ci.yml`.
It consists of the following stages:

1. **Commit Cycle**: Analyze the code and run unit tests.
   - Lint the code with `dart analyze`. It will check for any errors or warnings as `const` constructors, unused imports, etc.
   - Run unit tests with `flutter test`. It will check if the code is working as expected by running the tests in the `test/unit` directory.
2. **Acceptance Cycle**: Run integration and component test.
   - Run integration tests with `flutter drive --target=test_driver/app.dart`. It will check if the app is working as expected by running the tests in the `test/integration` directory. (Not implemented yet)
   - Run component tests with `flutter test test/component`. It will check if the components are working as expected by running the tests in the `test/component` directory.
3. **Push to master**: Merge the changes to the `master` branch.
   - Merge the changes to the `main` branch if all the previous stages pass.

With this pipeline, we ensure that the code is working as expected and that the changes do not break the app.
We can deploy at any time with confidence that the app from the `main` branch.

## Contributing
1. Fork the repository.
2. Create a new branch:
   ```sh
   git checkout -b feature/your-feature
   ```
3. Make your changes and commit them:
   ```sh
   git commit -m "Add your message"
   ```
4. Push to the branch:
   ```sh
   git push origin feature/your-feature
   ```
5. Open a pull request.
