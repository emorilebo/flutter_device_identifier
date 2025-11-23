library flutter_device_identifier;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// A Flutter plugin to get device identifiers (IMEI on older Android,
/// ANDROID_ID on newer Android, identifierForVendor on iOS) with proper
/// permission handling.
class FlutterDeviceIdentifier {
  FlutterDeviceIdentifier._();

  static const MethodChannel _channel = MethodChannel('flutter_device_identifier');

  /// Gets the device identifier.
  ///
  /// Returns:
  /// - **Android (API < 29)**: IMEI if permission granted, otherwise ANDROID_ID
  /// - **Android (API 29+)**: ANDROID_ID (IMEI not accessible)
  /// - **iOS**: identifierForVendor.uuidString
  ///
  /// Returns `null` if identifier cannot be retrieved.
  static Future<String?> getDeviceIdentifier() async {
    try {
      final String? identifier = await _channel.invokeMethod<String>('getDeviceIdentifier');
      return identifier;
    } on PlatformException catch (e) {
      // Log error but return null gracefully
      debugPrint('Error getting device identifier: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('Unexpected error getting device identifier: $e');
      return null;
    }
  }

  /// Checks if READ_PHONE_STATE permission is granted (Android only).
  ///
  /// Returns:
  /// - `true` on iOS (no permission needed)
  /// - `true` on Android 10+ (uses ANDROID_ID, no permission needed)
  /// - `true/false` on Android < 10 based on permission status
  static Future<bool> hasPermission() async {
    try {
      final bool? hasPermission = await _channel.invokeMethod<bool>('hasPermission');
      return hasPermission ?? true; // Default to true for iOS/Android 10+
    } on PlatformException catch (e) {
      debugPrint('Error checking permission: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('Unexpected error checking permission: $e');
      return false;
    }
  }

  /// Requests READ_PHONE_STATE permission (Android only).
  ///
  /// - No-op on iOS
  /// - No-op on Android 10+ (uses ANDROID_ID, no permission needed)
  /// - Shows permission dialog on Android < 10
  static Future<void> requestPermission() async {
    try {
      await _channel.invokeMethod('requestPermission');
    } on PlatformException catch (e) {
      debugPrint('Error requesting permission: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('Unexpected error requesting permission: $e');
      rethrow;
    }
  }
}

