# Contributing

Thank you for your interest in the Secure Privacy React Native SDK. Please follow the
[code of conduct](./CODE_OF_CONDUCT.md) in all your interactions with the project.

## Reporting issues and requesting features

This repository holds the published source of the SDK and is updated with each release. Changes
are made by the Secure Privacy team, so pull requests cannot be merged here directly.

- **Bugs and feature requests:** open a [GitHub issue](https://github.com/secureprivacy/react-native-mobile-consent/issues).
  Include the SDK version, React Native version, platform (Android / iOS) and the steps to
  reproduce.
- **Account or configuration questions:** contact [Secure Privacy support](https://secureprivacy.ai/contact-us).

## Building the SDK and the example app

The repository uses [Yarn workspaces](https://yarnpkg.com/features/workspaces): the library is in
the root directory and an example app is in `example/`. Use the Node.js version in
[`.nvmrc`](./.nvmrc).

Install the dependencies from the root directory:

```sh
yarn
```

The example app uses the local version of the library: JavaScript changes appear without a rebuild,
native changes need a rebuild of the example app.

```sh
yarn example start     # Metro
yarn example android   # run on Android
yarn example ios       # run on iOS
```

To edit the native code, open `example/android` in Android Studio or
`example/ios/ReactNativeMobileConsentExample.xcworkspace` in Xcode (the library's sources are under
`Pods > Development Pods > ReactNativeMobileConsent`).

Check the TypeScript and lint rules:

```sh
yarn typecheck
yarn lint
```
