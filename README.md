# ClimaXplorer

A Flutter weather application that provides real-time weather forecasts and device information using clean architecture principles.

## Features

- Weather Forecast: 7-day weather forecast with hourly predictions
- City Search: Search and view weather for any city using Google Places API
- Device Information: Display device model, OS version, and battery level
- Platform Channels: Native Android (Kotlin) and iOS (Swift) implementations

## Folder Structure

```
lib/
├── core/
│   ├── error/              # Error handling classes (for future use)
│   ├── platform/            # Platform-specific implementations
│   │   └── device_channel.dart
│   └── usecases/            # Shared use cases (for future use)
├── di/                      # Dependency injection
│   └── injector.dart
├── features/
│   ├── weather/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── weather_remote_data_source.dart
│   │   │   ├── models/
│   │   │   │   └── weather_model.dart
│   │   │   └── repositories/
│   │   │       └── weather_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── repositories/
│   │   │   │   └── weather_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_weather.dart
│   │   ├── presentation/
│   │   │   ├── bloc/
│   │   │   │   ├── weather_bloc.dart
│   │   │   │   ├── weather_event.dart
│   │   │   │   └── weather_state.dart
│   │   │   └── pages/
│   │   │       ├── weather_page.dart
│   │   │       └── seven_day_forecast_page.dart
│   │   └── widgets/
│   │       └── autocomplete_widget.dart
│   ├── device_info/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── device_info_model.dart
│   │   │   └── repositories/
│   │   │       └── device_info_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── repositories/
│   │   │   │   └── device_info_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_device_info.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── device_info_bloc.dart
│   │       │   ├── device_info_event.dart
│   │       │   └── device_info_state.dart
│   │       └── pages/
│   │           └── device_info_page.dart
│   └── home/
│       └── presentation/
│           └── pages/
│               └── home_page.dart
├── globals/
│   └── globals.dart
└── main.dart
```

## Setup Instructions

### Prerequisites

- Flutter SDK (3.6.0 or higher)
- Dart SDK
- Android Studio / Xcode (for native development)
- Android SDK / iOS development tools

### Installation Steps

- Configure API Keys

  Update lib/globals/globals.dart with your API keys:

## Architecture Decisions


The project follows Clean Architecture principles with clear separation of concerns:

- Domain Layer: Contains business logic, entities, and repository interfaces
- Data Layer: Implements repositories, data sources, and models
- Presentation Layer: UI components, BLoC for state management


### Dependency Injection: GetIt

Why GetIt?
- Lightweight: Simple and performant dependency injection
- Type Safety: Compile-time type checking
- Lazy Initialization: Dependencies are created only when needed
- Easy Testing: Can easily swap implementations for testing
# ClimaXplorer_task
