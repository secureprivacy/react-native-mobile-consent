import UIKit

/// Legacy app lifecycle: the AppDelegate owns the window and Info.plist declares no scene manifest.
/// iOS 27 refuses to launch such an app; ReactNativeMobileConsentExampleScene is the scene-based host.
@main
class AppDelegate: UIResponder, UIApplicationDelegate {
  var window: UIWindow?

  private var reactHost: ExampleReactHost?

  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    let window = UIWindow(frame: UIScreen.main.bounds)
    self.window = window
    reactHost = ExampleReactHost(window: window, launchOptions: launchOptions)
    return true
  }
}
