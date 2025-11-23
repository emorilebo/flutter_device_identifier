import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_device_identifier_method_channel.dart';

abstract class FlutterDeviceIdentifierPlatform extends PlatformInterface {
  /// Constructs a FlutterDeviceIdentifierPlatform.
  FlutterDeviceIdentifierPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterDeviceIdentifierPlatform _instance = MethodChannelFlutterDeviceIdentifier();

  /// The default instance of [FlutterDeviceIdentifierPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterDeviceIdentifier].
  static FlutterDeviceIdentifierPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterDeviceIdentifierPlatform] when
  /// they register themselves.
  static set instance(FlutterDeviceIdentifierPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Gets the device identifier.
  Future<String?> getDeviceIdentifier() {
    throw UnimplementedError('getDeviceIdentifier() has not been implemented.');
  }

  /// Checks if permission is granted.
  Future<bool> hasPermission() {
    throw UnimplementedError('hasPermission() has not been implemented.');
  }

  /// Requests permission.
  Future<void> requestPermission() {
    throw UnimplementedError('requestPermission() has not been implemented.');
  }
}
