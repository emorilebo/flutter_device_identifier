import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_device_identifier/flutter_device_identifier_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MethodChannelFlutterDeviceIdentifier', () {
    late MethodChannelFlutterDeviceIdentifier platform;
    const MethodChannel channel = MethodChannel('flutter_device_identifier');

    setUp(() {
      platform = MethodChannelFlutterDeviceIdentifier();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
        switch (methodCall.method) {
          case 'getDeviceIdentifier':
            return 'test-device-id';
          case 'hasPermission':
            return true;
          case 'requestPermission':
            return null;
          default:
            return null;
        }
      });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    test('getDeviceIdentifier', () async {
      expect(await platform.getDeviceIdentifier(), 'test-device-id');
    });

    test('hasPermission', () async {
      expect(await platform.hasPermission(), true);
    });

    test('requestPermission', () async {
      await expectLater(platform.requestPermission(), completes);
    });
  });
}
