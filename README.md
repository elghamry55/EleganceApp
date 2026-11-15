# Elegance App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Dio-00A98F?style=for-the-badge" alt="Dio" />
</p>

Elegance is a Flutter product browsing application that retrieves product data from the [DummyJSON Products API](https://dummyjson.com/products?limit=10). It presents products in a grid and provides a dedicated product details screen.

## Features

- Fetch up to 10 products from the DummyJSON Products API.
- Parse API responses into product model objects.
- Display products in a grid layout.
- Show a loading animation while products are being retrieved.
- Display product information through reusable product widgets.
- Includes separate product details and profile screen files in the application.

## Technology Stack

| Technology | Usage |
| --- | --- |
| Flutter & Dart | Mobile application development |
| Dio | HTTP requests |
| flutter_spinkit | Loading animation |
| DummyJSON Products API | Product data source |

## Getting Started

### Requirements

- Flutter SDK
- Dart SDK compatible with the project's `pubspec.yaml`
- Android Studio, VS Code, or another Flutter-supported IDE

### Run locally

```bash
git clone https://github.com/elghamry55/EleganceApp.git
cd EleganceApp
flutter pub get
flutter run
```

## API

The application requests product data from:

```
https://dummyjson.com/products?limit=10
```

## Developer

**Mahmoud Elghamry** · Flutter Developer
