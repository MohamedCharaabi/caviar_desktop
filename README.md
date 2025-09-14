# Caviar POS System

## Overview

Caviar is a modern Point of Sale (POS) system built with Flutter, designed to provide a seamless and efficient experience for retail and restaurant businesses. This desktop application offers a comprehensive solution for managing sales, orders, inventory, and customer interactions.

## Technology Stack

- **Framework**: [Flutter](https://flutter.dev/) - Google's UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase
- **State Management**: [Bloc](https://bloclibrary.dev/) - A predictable state management library that helps implement the BLoC (Business Logic Component) design pattern
- **API Communication**: [Retrofit](https://pub.dev/packages/retrofit) - A type-safe HTTP client for Dart, which generates API clients from REST API endpoints
- **Navigation**: [Go Router](https://pub.dev/packages/go_router) - A declarative routing package for Flutter that uses the Router API to provide a convenient, url-based API for navigating between different screens
- **Dependency Injection**: [Get It](https://pub.dev/packages/get_it) - A simple service locator for Dart and Flutter projects

## Features

### Home Dashboard

The home dashboard provides a comprehensive overview of your business operations, including sales statistics, active orders, and quick access to frequently used functions.

![Home Dashboard](readme_assets/Homepage_Dark%20Version.png)

### Manual Order System

The manual order feature allows staff to quickly create and customize orders, add items, apply discounts, and process payments.

![Manual Order](readme_assets/Manual%20Order.png)

### Automated Counter

Streamline your operations with our automated counter system that helps manage customer flow and service efficiency.

![Automated Counter](readme_assets/Automate%20remaining%20counter.png)

## Project Structure

The project follows a clean architecture approach with the following main directories:

- `/lib/app`: Core application setup
- `/lib/core`: Shared utilities, constants, and extensions
- `/lib/data`: Data sources, repositories, and models
- `/lib/domain`: Business logic, entities, and use cases
- `/lib/features`: Feature-specific implementations
- `/lib/di`: Dependency injection setup

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- IDE (VS Code, Android Studio, or IntelliJ IDEA)

### Installation

1. Clone the repository
   ```
   git clone https://github.com/MohamedCharaabi/caviar_desktop.git
   ```

2. Navigate to the project directory
   ```
   cd cavair_descktop
   ```

3. Install dependencies
   ```
   flutter pub get
   ```

4. Run the application
   ```
   flutter run
   ```

## Development

### Build Variants

The application supports multiple build variants:

- Development: `flutter run --flavor development -t lib/main_development.dart`
- Staging: `flutter run --flavor staging -t lib/main_staging.dart`
- Production: `flutter run --flavor production -t lib/main_production.dart`
