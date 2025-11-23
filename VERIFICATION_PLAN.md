# Verification Plan for flutter_device_identifier

This document outlines the testing and verification procedures for the `flutter_device_identifier` plugin.

## Prerequisites

1. **Development Environment**
   - Flutter SDK (3.0.0 or higher)
   - Android Studio / Xcode
   - Physical devices or emulators for testing

2. **Test Devices Required**
   - Android device/emulator with API level < 29 (Android 9 or below)
   - Android device/emulator with API level 29+ (Android 10 or above)
   - iOS device/simulator (iOS 12.0 or above)

## Testing Checklist

### 1. Unit Tests

**Location**: `test/flutter_device_identifier_test.dart`

**Run Command**:
```bash
cd flutter_device_identifier
flutter test
```

**Expected Results**:
- All unit tests should pass
- Tests cover success cases, error cases, and edge cases
- Method channel interactions are properly mocked

### 2. Example App - Basic Functionality

**Location**: `example/`

**Setup**:
```bash
cd flutter_device_identifier/example
flutter pub get
```

**Run on Android**:
```bash
flutter run -d <android-device-id>
```

**Run on iOS**:
```bash
flutter run -d <ios-device-id>
```

**Test Cases**:

#### Android (API < 29)
1. **Permission Not Granted Initially**
   - Launch app
   - Verify "Permission Not Granted" status is shown
   - Tap "Request Permission"
   - Grant permission when prompted
   - Verify "Permission Granted" status appears
   - Tap "Get Device Identifier"
   - Verify IMEI is displayed (15-digit number)

2. **Permission Denied**
   - Launch app
   - Tap "Request Permission"
   - Deny permission when prompted
   - Verify "Permission Not Granted" status
   - Tap "Get Device Identifier"
   - Verify ANDROID_ID is displayed (fallback)

3. **Permission Already Granted**
   - Grant permission in system settings before launching
   - Launch app
   - Verify "Permission Granted" status
   - Tap "Get Device Identifier"
   - Verify IMEI is displayed

#### Android (API 29+)
1. **No Permission Required**
   - Launch app on Android 10+ device
   - Verify "Permission Granted" status (always true)
   - Tap "Get Device Identifier"
   - Verify ANDROID_ID is displayed (not IMEI)
   - Note: IMEI should NOT be accessible even if permission is requested

2. **Permission Request (No-op)**
   - Tap "Request Permission"
   - Verify no permission dialog appears
   - Verify identifier still works

#### iOS
1. **Basic Functionality**
   - Launch app on iOS device/simulator
   - Note: No permission section should appear (iOS doesn't need permission)
   - Tap "Get Device Identifier"
   - Verify identifierForVendor UUID is displayed (format: XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX)

2. **Identifier Stability**
   - Get identifier
   - Close and reopen app
   - Get identifier again
   - Verify same identifier is returned
   - Note: identifierForVendor persists until all apps from vendor are uninstalled

### 3. Error Handling Tests

**Test Scenarios**:

1. **Null Identifier Handling**
   - Modify native code temporarily to return null
   - Verify app handles null gracefully (shows "No identifier retrieved yet")
   - No crashes should occur

2. **Platform Exception Handling**
   - Verify error messages are displayed in red error card
   - App should remain functional after errors

3. **Network/System Errors**
   - Test on device with restricted permissions
   - Verify graceful degradation

### 4. Integration Tests

**Manual Verification Steps**:

1. **Android API Level Detection**
   - Verify plugin correctly detects API level
   - Verify appropriate method (IMEI vs ANDROID_ID) is used

2. **Permission Flow**
   - Test complete permission request flow
   - Verify permission status updates correctly
   - Test permission revocation (revoke in settings, then check)

3. **Cross-Platform Consistency**
   - Verify API works the same way on both platforms
   - Verify error handling is consistent

### 5. Edge Cases

1. **Multiple Rapid Calls**
   - Rapidly tap "Get Device Identifier" multiple times
   - Verify no crashes, proper loading states

2. **App Lifecycle**
   - Get identifier
   - Put app in background
   - Return to app
   - Verify identifier still accessible

3. **Permission State Changes**
   - Grant permission, get identifier
   - Revoke permission in system settings
   - Return to app, check permission status
   - Verify correct behavior

## Verification Checklist

### Android (API < 29)
- [ ] Permission request dialog appears
- [ ] IMEI is retrieved when permission granted
- [ ] ANDROID_ID is used as fallback when permission denied
- [ ] Permission status is correctly reported
- [ ] No crashes on permission denial

### Android (API 29+)
- [ ] No permission dialog appears (uses ANDROID_ID)
- [ ] ANDROID_ID is always returned
- [ ] IMEI is NOT accessible (even with permission)
- [ ] Permission status always reports true

### iOS
- [ ] identifierForVendor is returned
- [ ] No permission prompts appear
- [ ] Identifier format is correct UUID
- [ ] Identifier persists across app restarts

### General
- [ ] All unit tests pass
- [ ] Example app runs without errors
- [ ] Error handling works correctly
- [ ] UI is responsive and user-friendly
- [ ] Documentation is clear and accurate

## Performance Testing

1. **Response Time**
   - Measure time to get identifier (< 100ms expected)
   - Measure time to check permission (< 50ms expected)

2. **Memory**
   - Check for memory leaks during repeated calls
   - Verify no excessive memory usage

## Security & Privacy Verification

1. **Permission Handling**
   - Verify permission is only requested when needed
   - Verify permission rationale is clear (if adding one)

2. **Data Handling**
   - Verify identifier is not logged unnecessarily
   - Verify no sensitive data is exposed in logs

3. **Compliance**
   - Review Google Play Store policies
   - Ensure privacy policy mentions identifier collection
   - Verify GDPR/CCPA compliance considerations

## Known Limitations to Verify

1. **Android 10+ IMEI Restriction**
   - Verify IMEI is truly inaccessible on Android 10+
   - Document that ANDROID_ID is used instead

2. **iOS identifierForVendor Behavior**
   - Verify identifier resets when all vendor apps are uninstalled
   - Document this behavior clearly

3. **Permission Denial Handling**
   - Verify graceful fallback to ANDROID_ID
   - Verify app continues to function

## Reporting Issues

When testing, document:
- Device model and OS version
- API level (Android) or iOS version
- Steps to reproduce
- Expected vs actual behavior
- Screenshots if applicable
- Logs from `flutter run -v`

## Automated Testing (Future Enhancement)

Consider adding:
- Integration tests using `flutter_driver` or `integration_test`
- CI/CD pipeline with automated tests
- Test coverage reporting

## Sign-off

After completing all verification steps:
- [ ] All tests pass
- [ ] Example app works on all target platforms
- [ ] Documentation is complete
- [ ] Code review completed
- [ ] Ready for release

---

**Last Updated**: 2024-01-01
**Tested By**: [Name]
**Version**: 0.1.0


