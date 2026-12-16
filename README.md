# @secureprivacy/react-native-mobile-consent

The **Secure Privacy React Native SDK** provides a unified way to collect, manage, and signal user consent for the **Android** and **iOS** platforms.

It exposes a simple JavaScript API for consent handling, making your app compliant with GDPR, CCPA, and other privacy regulations.

------------------------------------------------------------------------

## Installation

``` sh
npm install @secureprivacy/react-native-mobile-consent
```

For iOS, install pods:

``` sh
cd ios && pod install
```

`pod install` downloads the native iOS SDK (a checksum-verified xcframework, about 1.3 MB) the
first time, so it needs network access once. No Podfile changes are needed.

------------------------------------------------------------------------

## Quick Start

``` ts
import { SecurePrivacyMobileConsent } from '@secureprivacy/react-native-mobile-consent';

const result = await SecurePrivacyMobileConsent.initialiseSDK(
  // Android
  {
    applicationId: 'ANDROID_APP_ID',
    secondaryApplicationId: 'ANDROID_SECONDARY_APP_ID', // optional
  },
  // iOS
  {
    applicationId: 'IOS_APP_ID',
    secondaryApplicationId: 'IOS_SECONDARY_APP_ID', // optional
  }
);

if (result.code === 200) {
  // Initialised: show the consent banner, read the consent status, ...
}
```

------------------------------------------------------------------------

## Full Documentation

Complete setup instructions, configuration guides, event handling, and advanced usage are available here:

👉 https://docs.secureprivacy.ai/guides/mobile/react-native-sdk/01-setup-and-initialisation/

------------------------------------------------------------------------

## Platform Support

- ✅ Android
- ✅ iOS

------------------------------------------------------------------------

## License

© Secure Privacy. All rights reserved.
