import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider

/// Starts the example's React Native root in a window. Both iOS hosts use it: the legacy host from its
/// AppDelegate, the scene-based host from its SceneDelegate.
final class ExampleReactHost {
  private let reactNativeDelegate: ReactNativeDelegate
  private let reactNativeFactory: RCTReactNativeFactory

  init(window: UIWindow, launchOptions: [UIApplication.LaunchOptionsKey: Any]?) {
    let delegate = ReactNativeDelegate()
    let factory = RCTReactNativeFactory(delegate: delegate)
    delegate.dependencyProvider = RCTAppDependencyProvider()

    reactNativeDelegate = delegate
    reactNativeFactory = factory

    factory.startReactNative(
      withModuleName: "ReactNativeMobileConsentExample",
      in: window,
      initialProperties: Self.launchConfig(),
      launchOptions: launchOptions
    )
  }

  /// App IDs can be passed as launch arguments (`-primaryAppId <id>`), which land in the argument
  /// domain of `UserDefaults`; they reach JS as initial props.
  private static func launchConfig() -> [String: String] {
    ["primaryAppId", "secondaryAppId"].reduce(into: [:]) { config, key in
      config[key] = UserDefaults.standard.string(forKey: key)
    }
  }
}

class ReactNativeDelegate: RCTDefaultReactNativeFactoryDelegate {
  override func sourceURL(for bridge: RCTBridge) -> URL? {
    self.bundleURL()
  }

  override func bundleURL() -> URL? {
#if DEBUG
    RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
#else
    Bundle.main.url(forResource: "main", withExtension: "jsbundle")
#endif
  }
}
