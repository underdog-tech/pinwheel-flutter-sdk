# Change Log

All notable changes to this project will be documented in this file.

## 4.x Releases

- `4.x` Releases - [4.3.0](#430) | [4.2.0](#420) | [4.1.0](#410) | [4.0.1](#401) | [4.0.0](#400)

## 3.x Releases

- `3.x` Releases - [3.0.0](#300) | [3.1.0](#310) | [3.2.0](#320)

## 2.4.x Releases

- `2.4.x` Releases - [2.4.0](#240)

## 2.3.x Releases

- `2.3.x` Releases - [2.3.0](#230) | [2.3.1](#231) | [2.3.2](#232)

## 0.0.x Releases

- `0.0.x` Releases - [0.0.1](#001) | [0.0.2](#002) | [0.0.3](#003)

---

### [4.3.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/v4.3.0)

- Add Swift Package Manager support (`ios/pinwheel/Package.swift`) alongside CocoaPods (`ios/pinwheel.podspec`). SwiftPM support requires Flutter 3.41+; apps using CocoaPods continue to work with no setup changes. Apps on Flutter < 3.41 that opted into experimental SwiftPM should upgrade to Flutter 3.41+ or disable SwiftPM (`flutter config --no-enable-swift-package-manager`) to use CocoaPods.
- Bundle `PinwheelSDK.xcframework` (4.1.1, which adds SSE support for Link) directly inside the plugin, removing the dependency on CocoaPods trunk.
- Migrate the example app's iOS project to Swift Package Manager and add CI verification for the vendored iOS binary.

### [4.2.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/4.2.0)

- Removes DataDog from the SDK, reducing bundle size.

### [4.1.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/4.1.0)

#### Updated

- Updates the iOS dependency to [Pinwheel iOS 4.1.0](https://github.com/underdog-tech/pinwheel-ios-sdk/releases/tag/4.1.0).
- Updates the Android dependency to [Pinwheel Android 4.1.3](https://github.com/underdog-tech/pinwheel-android-sdk/releases/tag/4.1.3).

#### Notes

- Android: camera-based identity verification flows (e.g. DoorDash) are now supported when the host activity is a `FragmentActivity`. The plugin hosts Link in a `PinwheelFragment` so that it can request camera permission.
- Docs: adds camera access requirements for Android and iOS. See [Camera access](README.md#camera-access).

#### Breaking Changes

- Android `minSdkVersion` is now 23. API 22 is no longer supported, matching the Pinwheel Android SDK.

#### Action Required

- Android: camera-based verification flows require the `android.permission.CAMERA` permission. It is declared by the Pinwheel Android SDK and merged into your app's manifest automatically, and the SDK requests it at runtime when a flow needs the camera.
- iOS: add the `NSCameraUsageDescription` key to your app's `Info.plist`. iOS terminates apps that access the camera without it.

---

### [4.0.1](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/4.0.1)

- Adds CircleCI release validation and GitHub Actions tag-triggered pub.dev publishing.

### [4.0.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/4.0.0)

#### Notes

- Upgrades the SDK to target the latest verison of Link: v4.
- Adds support for a new set of bill and account lifecycle events.

#### Breaking Changes

- The `billRemoved` event handler now uses `PinwheelBillEvent` instead of `PinwheelBillSwitchEvent`.

#### Non-breaking Changes

- An optional `accountId` field has been added to `PinwheelBillSwitchPayload`.

#### New event types

- `billSwitchFailure`
- `billAdded`
- `billEdited`
- `billMarkedInactive`
- `billSwitchPlatformsAdded`
- `billSwitchPlatformsRemoved`
- `billCancelSuccess`
- `billCancelFailure`
- `calendarSync`
- `customerTermsAccepted`
- `userActivated`

### [3.2.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/3.2.0)

#### Added

- Added support for `input_allocation` event
  - Added by [Wes Garlock](https://github.com/wes-garlock) in Pull Request [#18](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/43).

### [3.1.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/3.1.0)

#### Updated

- Updated Android and iOS versions.
- Supports dark mode via the `useDarkMode` parameter.
- Adds support for `other_event`.

### [3.0.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/3.0.0)

This new major version bump introduces an updated API to support partner-based switches. Expands internal functionality to support a broader range of platforms and increase conversion rate.

#### Changed

- The `action` field in `input_allocation` event is now optional.
- The `params` field in the `success` event uses the `input_allocation` schema with fields `action` and `allocation`.

#### Removed

- Removed `LinkResult` type export. This was the old `success` event payload. The new payload has the same format as the newly exported `SuccessEventPayload`.
- Removed `EventPayload` type export. The event handler function will now be implicitly typed.
- Removed `ScreenTransition` type export. Use `ScreenTransitionEventPayload` instead.
- Removed `EmptyPayloadObject` type export.
- Removed `Error` type export. Use `ErrorEventPayload` instead. (`Error` was marked as deprecated in version 2.)
- Removed `ErrorType` type export. Use `PinwheelErrorType` instead. (`ErrorType` was marked as deprecated in version 2.)
- Removed `input_amount` event. Use `input_allocation` even instead.
- Removed `PINWHEEL_MESSAGE_TYPES`.

### [2.4.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.4.0)

#### Updated

- Updated Android and iOS versions
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#31](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/31).

### [2.3.6](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.6)

#### Updated

- Updated Android project
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#18](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/25).

### [2.3.5](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.5)

#### Added

- Added support for `input_allocation` event
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#18](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/23).

### [2.3.4](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.4)

#### Updated

- Updated to use built_value 8.3.2
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#18](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/20).
- Updated models
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#18](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/21).

### [2.3.3](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.3)

#### Updated

- Updated to use Flutter 3.0.0
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#18](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/18).

### [2.3.2](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.2)

#### Added

- Add support for input_required event.
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#16](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/16).

### [2.3.1](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.1)

#### Added

- Add support for platformId in success event payload.
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#14](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/14).

### [2.3.0](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/2.3.0)

#### Added

- Add support for login_attempt to example app.
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#12](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/12).
- Add support for login attempt event
  - Added by [Robby Abaya](https://github.com/rawbee) in Pull Request [#11](https://github.com/underdog-tech/pinwheel-flutter-sdk/pull/11).

### [0.0.3](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/0.0.3)

#### Added

- Added proguard R8 rule to protect Android Plugin classes from being removed.

### [0.0.2](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/0.0.2)

#### Updated

- Update iOS dependency to [2.3.6](https://github.com/underdog-tech/pinwheel-ios-sdk/releases)
- Update Android dependency to [2.3.11](https://github.com/underdog-tech/pinwheel-android-sdk/releases)

### [0.0.1](https://github.com/underdog-tech/pinwheel-flutter-sdk/releases/tag/0.0.1)

Beta release
