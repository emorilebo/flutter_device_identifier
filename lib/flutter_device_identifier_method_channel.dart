import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_device_identifier_platform_interface.dart';

/// An implementation of [FlutterDeviceIdentifierPlatform] that uses method channels.
class MethodChannelFlutterDeviceIdentifier extends FlutterDeviceIdentifierPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_device_identifier');

  @override
  Future<String?> getDeviceIdentifier() async {
    try {
      final String? identifier = await methodChannel.invokeMethod<String>('getDeviceIdentifier');
      return identifier;
    } on PlatformException catch (e) {
      debugPrint('MethodChannelFlutterDeviceIdentifier: Error getting device identifier: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('MethodChannelFlutterDeviceIdentifier: Unexpected error getting device identifier: $e');
      return null;
    }
  }

  @override
  Future<bool> hasPermission() async {
    try {
      final bool? hasPermission = await methodChannel.invokeMethod<bool>('hasPermission');
      return hasPermission ?? true; // Default to true for iOS/Android 10+
    } on PlatformException catch (e) {
      debugPrint('MethodChannelFlutterDeviceIdentifier: Error checking permission: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('MethodChannelFlutterDeviceIdentifier: Unexpected error checking permission: $e');
      return false;
    }
  }

  @override
  Future<void> requestPermission() async {
    try {
      await methodChannel.invokeMethod('requestPermission');
    } on PlatformException catch (e) {
      debugPrint('MethodChannelFlutterDeviceIdentifier: Error requesting permission: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('MethodChannelFlutterDeviceIdentifier: Unexpected error requesting permission: $e');
      rethrow;
    }
  }
}
