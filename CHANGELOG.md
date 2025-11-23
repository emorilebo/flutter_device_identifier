# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] - 2024-01-01

### Changed
- Refactored to use Federated Plugin Architecture (Platform Interface).
- Improved internal error handling and logging.
- Updated documentation and examples.

### Added
- `flutter_device_identifier_platform_interface` dependency.

## [0.1.0] - 2024-01-01

### Added
- Initial release
- Android support with IMEI reading for API < 29
- Android fallback to ANDROID_ID for API 29+
- iOS support with identifierForVendor
- Permission checking and requesting methods
- Comprehensive error handling
- Example app demonstrating usage
- Unit tests for Dart side
- Complete documentation


