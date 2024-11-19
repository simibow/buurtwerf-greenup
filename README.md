# Project Name

## Overview
Provide a brief description of your project, its purpose, and its main features.

## Table of Contents
- [Installation](#installation)
- [Usage](#usage)
- [Code Structure](#code-structure)
- [Running Tests](#running-tests)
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


## Running Tests
To run the tests, use the following command:
```sh
flutter test
```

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
