# Codemagic PoC

A small iOS-only Flutter app for trying out Codemagic builds.

Pages: Home, Tasks, Task details, Settings, About. The About page shows the
Codemagic build number and commit. Data is kept in memory only.

## Run the checks locally

    flutter pub get
    flutter analyze
    flutter test

Building for iOS needs macOS with Xcode, which is what Codemagic provides.

## 1. First build: `ios-simulator` (no Apple account)

1. Push this folder to a GitHub, GitLab or Bitbucket repository, with
   `codemagic.yaml` at the repository root.
2. In Codemagic, add the repository as a Flutter app and choose the
   `codemagic.yaml` configuration.
3. Start a build with the **iOS Simulator (no signing)** workflow.

The result is a `Runner.app` for the iOS Simulator. It cannot be installed on a
real iPhone.

## 2. Real iPhone: `ios-testflight` (paid Apple Developer account)

1. Choose your own bundle ID and replace `com.testapp.codemagicPoc` in both
   `codemagic.yaml` and `ios/Runner.xcodeproj/project.pbxproj`.
2. Register that bundle ID in the Apple Developer portal and create the app in
   App Store Connect.
3. In App Store Connect, create an API key with the App Manager role. Add it to
   the Codemagic Developer Portal integration with the name `codemagic_api_key`
   (or change the name in `codemagic.yaml`).
4. In Codemagic's code signing identities, add an Apple Distribution
   certificate and an App Store provisioning profile for the bundle ID.
5. Start a build with the **iOS TestFlight (signed)** workflow.
6. When Apple finishes processing the upload, add yourself as an internal
   tester in TestFlight and install the app.

Builds are started by hand. To build on every push, add a `triggering` section
to a workflow.
