# Flutter Design

Interactive Material Design documentation app built with Flutter Web.

## Getting Started

### Run the App on Web (Port 8080)
To start the application locally on port 8080, run the following command:
```bash
flutter run -d web-server --web-port 8080
```

## Running Tests

This project supports unit, widget, integration, and E2E testing.

### 1. Unit & Widget Tests
To run local unit and widget tests:
```bash
flutter test
```

### 2. Flutter Integration Tests
To run flow-based integration tests using Flutter's native test package:
- All integration tests:
  ```bash
  flutter test integration_test/
  ```
- A specific test file:
  ```bash
  flutter test integration_test/app_test.dart
  ```
