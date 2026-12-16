import UIKit

/// Scene-based app lifecycle: Info.plist declares a UIApplicationSceneManifest and SceneDelegate owns
/// the window, so the AppDelegate owns none.
@main
class AppDelegate: UIResponder, UIApplicationDelegate {
  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    true
  }
}
