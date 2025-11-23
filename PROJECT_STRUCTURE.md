# Project Structure

This document outlines the structure of the `flutter_device_identifier` plugin.

## Root Directory

```
flutter_device_identifier/
├── lib/                          # Dart source code
│   └── flutter_device_identifier.dart
├── test/                         # Unit tests
│   └── flutter_device_identifier_test.dart
├── android/                      # Android native implementation
│   ├── build.gradle
│   └── src/main/
│       ├── AndroidManifest.xml
│       └── kotlin/com/example/flutter_device_identifier/
│           └── FlutterDeviceIdentifierPlugin.kt
├── ios/                          # iOS native implementation
│   ├── Classes/
│   │   └── FlutterDeviceIdentifierPlugin.swift
│   └── flutter_device_identifier.podspec
├── example/                      # Example Flutter app
│   ├── lib/
│   │   └── main.dart
│   ├── android/
│   │   └── app/src/main/
│   │       ├── AndroidManifest.xml
│   │       └── kotlin/.../MainActivity.kt
│   ├── ios/
│   │   └── Runner/Info.plist
│   └── pubspec.yaml
├── pubspec.yaml                  # Plugin dependencies and metadata
├── analysis_options.yaml         # Linting rules
├── README.md                     # User documentation
├── CHANGELOG.md                  # Version history
├── LICENSE                       # MIT License
├── VERIFICATION_PLAN.md          # Testing and verification guide
└── .gitignore                    # Git ignore rules
```

## Key Files

### Dart Implementation
- **lib/flutter_device_identifier.dart**: Main Dart API with three methods:
  - `getDeviceIdentifier()`: Returns device identifier
  - `hasPermission()`: Checks permission status
  - `requestPermission()`: Requests permission

### Android Implementation
- **android/src/main/kotlin/.../FlutterDeviceIdentifierPlugin.kt**: 
  - Handles IMEI reading for API < 29
  - Falls back to ANDROID_ID for API 29+
  - Manages permission requests

### iOS Implementation
- **ios/Classes/FlutterDeviceIdentifierPlugin.swift**:
  - Returns identifierForVendor
  - No permission required

### Tests
- **test/flutter_device_identifier_test.dart**: Unit tests covering:
  - Success cases
  - Error handling
  - Permission scenarios
  - Edge cases

### Example App
- **example/lib/main.dart**: Complete Flutter app demonstrating:
  - Permission handling
  - Device identifier retrieval
  - Error handling
  - Platform-specific UI

## Building and Testing

1. **Run unit tests**:
   ```bash
   cd flutter_device_identifier
   flutter test
   ```

2. **Run example app**:
   ```bash
   cd flutter_device_identifier/example
   flutter pub get
   flutter run
   ```

3. **Analyze code**:
   ```bash
   cd flutter_device_identifier
   flutter analyze
   ```

## Platform Support

- **Android**: API 21+ (Android 5.0+)
- **iOS**: iOS 12.0+

## Method Channel

The plugin uses the method channel name: `flutter_device_identifier`

Methods:
- `getDeviceIdentifier`: Returns device identifier
- `hasPermission`: Returns permission status
- `requestPermission`: Requests permission (Android only)


