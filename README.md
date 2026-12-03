# Adobe Experience Platform Edge Identity Mobile Extension

[![SPM](https://img.shields.io/github/v/release/adobe/aepsdk-edgeidentity-ios?label=SPM&logo=apple&logoColor=white&color=orange)](https://github.com/adobe/aepsdk-edgeidentity-ios/releases)
[![CircleCI](https://img.shields.io/circleci/project/github/adobe/aepsdk-edgeidentity-ios/main.svg?label=Build&logo=circleci)](https://circleci.com/gh/adobe/workflows/aepsdk-edgeidentity-ios)
[![Code Coverage](https://img.shields.io/codecov/c/github/adobe/aepsdk-edgeidentity-ios/main.svg?label=Coverage&logo=codecov)](https://codecov.io/gh/adobe/aepsdk-edgeidentity-ios/branch/main)

## About this project

The AEP Edge Identity mobile extension enables handling of user identity data from a mobile application when using the [Adobe Experience Platform SDK](https://developer.adobe.com/client-sdks) and the Edge Network extension.

## Requirements
- Xcode 15.3 (or newer)
- Swift 5.10 (or newer)
- iOS 15.0 (or newer) and tvOS 15.0 (or newer)

## Installation

Swift Package Manager is the supported installation option. CocoaPods is no longer supported.

### [Swift Package Manager](https://github.com/apple/swift-package-manager)

To add the AEPEdgeIdentity Package to your application, from the Xcode menu select:

`File > Add Packages...`

> **Note** 
>  The menu options may vary depending on the version of Xcode being used.

Enter the URL for the AEPEdgeIdentity package repository: `https://github.com/adobe/aepsdk-edgeidentity-ios.git`.

When prompted, input a specific version or a range of version for Version rule.

Alternatively, if your project has a `Package.swift` file, you can add AEPEdgeIdentity directly to your dependencies:

```
dependencies: [
	.package(url: "https://github.com/adobe/aepsdk-edgeidentity-ios.git", .upToNextMajor(from: "5.0.0"))
],
targets: [
   	.target(name: "YourTarget",
    		dependencies: ["AEPEdgeIdentity"],
          	path: "your/path")
]
```

### Binaries

To generate an `AEPEdgeIdentity.xcframework`, run the following command:

```ruby
$ make archive
```

This downloads the released AEPCore, AEPServices and AEPRulesEngine XCFrameworks into `.deps` (`make setup-deps`, version set by `AEPCORE_VERSION` in the `Makefile`) and generates the xcframework under the `build` folder. Drag and drop all the `.xcframeworks` to your app target in Xcode.

## Development

The project uses Swift Package Manager only. There is no workspace and no setup step; Xcode resolves the packages when a project is opened.

| Project | Contents | Open with |
| --- | --- | --- |
| `TestApps/AEPEdgeIdentitySPMTests/AEPEdgeIdentitySPMTests.xcodeproj` | Unit and functional tests. Uses this checkout of AEPEdgeIdentity and resolves AEPCore and [AEPTestUtils](https://github.com/adobe/aepsdk-testutils-ios) by URL. | `make open-tests` |
| `SampleApps/AEPEdgeIdentityTestApp.xcodeproj` | Sample apps `TestApp` (iOS), `TestApptvOS` and `TestAppObjC`. Uses this checkout of AEPEdgeIdentity and resolves the other AEP packages by URL. | `make open-app` |
| `AEPEdgeIdentity.xcodeproj` | Framework target used only to build the release XCFramework. | `make open` |

To try local changes of a dependency (for example AEPCore), drag its checkout into the open test or sample app project in Xcode. Xcode uses the local package instead of the remote one. Do not commit that change.

#### Command line integration

You can run all the test suites from command line:

~~~
make test
~~~

Other useful targets:

| Command | Description |
| --- | --- |
| `make unit-test-ios`, `make functional-test-ios`, `make unit-test-tvos`, `make functional-test-tvos` | Run one test suite |
| `make build-sample-apps` | Build every sample app |
| `make check-test-setup` | Check that `Package.swift` ships no test code, every test file is in the test project and the framework project matches `Package.swift` |
| `make test-SPM-integration` | Build a Swift package that depends on this checkout |
| `make build-swift6`, `make test-swift6-consumer` | Build the SDK in Swift 6 language mode and a Swift 6 consumer |
| `make build-min-toolchain` | Build the package with the toolchain on the PATH (CI runs it on Xcode 15.4) |
| `make lint` | Run SwiftLint (install it with `brew install swiftlint`) |

### Kept until aepsdk-commons is fixed

CI runs on CircleCI (`.circleci/config.yml`) and on GitHub Actions. The GitHub workflows (`build-and-test.yml`, `release.yml`, `update-versions.yml`) call the shared [aepsdk-commons](https://github.com/adobe/aepsdk-commons) workflows, which still run CocoaPods steps. Until those steps become optional, this repository keeps a stub `Gemfile` (for `bundle install`) and the no-op `make ci-pod-install` and `make test-podspec` targets. CocoaPods is not used anywhere else.

## Related Projects

| Project                                                      | Description                                                  |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| [AEPCore Extensions](https://github.com/adobe/aepsdk-core-ios) | The AEPCore and AEPServices represent the foundation of the Adobe Experience Platform SDK. |
| [AEPEdge Extension](https://github.com/adobe/aepsdk-edge-ios) | The AEPEdge extension allows you to send data to the Adobe Experience Platform (AEP) from a mobile application. |
| [AEP SDK Sample App for iOS](https://github.com/adobe/aepsdk-sample-app-ios) | Contains iOS sample apps for the AEP SDK. Apps are provided for both Objective-C and Swift implementations. |
| [AEP SDK Sample App for Android](https://github.com/adobe/aepsdk-sample-app-android) | Contains Android sample app for the AEP SDK.                 |
## Contributing

Contributions are welcomed! Read the [Contributing Guide](./.github/CONTRIBUTING.md) for more information.

## Licensing

This project is licensed under the Apache V2 License. See [LICENSE](LICENSE) for more information.
