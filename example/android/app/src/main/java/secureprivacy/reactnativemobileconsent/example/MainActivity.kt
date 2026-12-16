package secureprivacy.reactnativemobileconsent.example

import android.os.Bundle
import com.facebook.react.ReactActivity
import com.facebook.react.ReactActivityDelegate
import com.facebook.react.defaults.DefaultNewArchitectureEntryPoint.fabricEnabled
import com.facebook.react.defaults.DefaultReactActivityDelegate

class MainActivity : ReactActivity() {

  /**
   * Returns the name of the main component registered from JavaScript. This is used to schedule
   * rendering of the component.
   */
  override fun getMainComponentName(): String = "ReactNativeMobileConsentExample"

  /**
   * Returns the instance of the [ReactActivityDelegate]. We use [DefaultReactActivityDelegate]
   * which allows you to enable New Architecture with a single boolean flags [fabricEnabled]
   */
  override fun createReactActivityDelegate(): ReactActivityDelegate =
      object : DefaultReactActivityDelegate(this, mainComponentName, fabricEnabled) {
        // App IDs can be passed at launch as intent extras; they reach JS as initial props.
        override fun getLaunchOptions(): Bundle? {
          val extras = intent?.extras ?: return null
          return Bundle().apply {
            LAUNCH_CONFIG_KEYS.forEach { key -> extras.getString(key)?.let { putString(key, it) } }
          }
        }
      }

  private companion object {
    val LAUNCH_CONFIG_KEYS = listOf("primaryAppId", "secondaryAppId")
  }
}
