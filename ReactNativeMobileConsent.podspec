require "json"
require "digest"
require "fileutils"
require "tmpdir"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

# The Secure Privacy iOS SDK this bridge is built against. From 0.4.0 the SDK is no longer
# published to CocoaPods trunk; it ships as an xcframework zip (the same binary its Swift Package
# uses). `pod install` downloads it once, verifies the checksum and vendors it into this pod.
# Neither this repository nor the npm package carries the binary.
# The version is written once: the download URL is built from it. Bump it together with sha256.
sp_ios_sdk_version = "0.4.1"
sp_ios_sdk = {
  version: sp_ios_sdk_version,
  url: "https://cdn.secureprivacy.ai/cocoapods/SPMobileConsent.xcframework-v#{sp_ios_sdk_version}.zip",
  sha256: "5161f36f3a3ebf0fa814bf4c5116a492ecfa047ec76d7e058b58641f7c83665f",
}

# Downloads `sdk` into ios/Frameworks unless that exact build is already there. A lambda, not a
# method: CocoaPods evaluates podspecs inside its own module, where a top-level `def` is unreachable.
sp_fetch_ios_sdk = lambda do |sdk|
  dir = File.join(__dir__, "ios", "Frameworks")
  name = "SPMobileConsent.xcframework"
  stamp_file = File.join(dir, ".sp-sdk.json")
  stamp = (JSON.parse(File.read(stamp_file)) rescue nil)
  framework = File.join(dir, name)
  return if stamp && stamp["sha256"] == sdk[:sha256] && File.directory?(framework)

  Pod::UI.puts "[ReactNativeMobileConsent] Downloading the Secure Privacy iOS SDK #{sdk[:version]}"
  Dir.mktmpdir("sp-ios-sdk") do |tmp|
    zip = File.join(tmp, "sdk.zip")
    unless system("curl", "-fsSL", "--retry", "3", "-o", zip, sdk[:url])
      raise Pod::Informative, "[ReactNativeMobileConsent] Could not download the iOS SDK from #{sdk[:url]}"
    end
    actual = Digest::SHA256.file(zip).hexdigest
    unless actual == sdk[:sha256]
      raise Pod::Informative, "[ReactNativeMobileConsent] iOS SDK checksum mismatch: expected #{sdk[:sha256]}, got #{actual}"
    end
    unless system("ditto", "-x", "-k", zip, tmp) && File.directory?(File.join(tmp, name))
      raise Pod::Informative, "[ReactNativeMobileConsent] The iOS SDK archive has no #{name}"
    end

    FileUtils.rm_rf(dir)
    FileUtils.mkdir_p(dir)
    FileUtils.mv(File.join(tmp, name), framework)
    File.write(stamp_file, JSON.pretty_generate(sdk.merge(source: "cdn")))
  end
end

sp_fetch_ios_sdk.call(sp_ios_sdk)

Pod::Spec.new do |s|
  s.name         = "ReactNativeMobileConsent"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => min_ios_version_supported }
  # Only read when the pod is fetched by name (spec lint / trunk). React Native installs it by path
  # from node_modules, where CocoaPods ignores it. Releases are tagged vX.Y.Z in that repository.
  s.source       = { :git => package["repository"]["url"], :tag => "v#{s.version}" }

  # Top level of ios/ only: ios/Frameworks holds the downloaded SDK, whose headers are not ours.
  # (exclude_files would also drop the vendored framework.)
  s.source_files = "ios/*.{h,m,mm,swift,cpp}"
  s.private_header_files = "ios/*.h"
  s.vendored_frameworks = "ios/Frameworks/SPMobileConsent.xcframework"

  # REQUIRED FOR SWIFT PODS
  s.requires_arc = true
  s.swift_version = "5.0"

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES'
  }

  install_modules_dependencies(s)
end
