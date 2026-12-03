## Getting started

The Adobe Experience Platform Identity for Edge Network extension has the following peer dependency, which must be installed prior to installing the identity extension:
- [AEPCore](https://github.com/adobe/aepsdk-core-ios#readme)

## Add the AEP Identity extension to your app

### Download and import the Identity extension

> **Note**
> The following instructions are for configuring an application using Adobe Experience Platform Edge mobile extensions. If an application will include both Edge Network and Adobe Solution extensions, both the Identity for Edge Network and Identity for Experience Cloud ID Service extensions are required. Find more details in the [Frequently Asked Questions](https://aep-sdks.gitbook.io/docs/foundation-extensions/identity-for-edge-network/identity-faq) page.


1. Add the Mobile Core, Edge and Edge Identity extensions to your project using Swift Package Manager. From the Xcode menu select `File > Add Package Dependencies...` and add the following package repositories:

  - `https://github.com/adobe/aepsdk-core-ios.git` (product `AEPCore`)
  - `https://github.com/adobe/aepsdk-edge-ios.git` (product `AEPEdge`)
  - `https://github.com/adobe/aepsdk-edgeidentity-ios.git` (product `AEPEdgeIdentity`)

  If your project has a `Package.swift` file, add them to its dependencies instead:

  ```swift
  dependencies: [
      .package(url: "https://github.com/adobe/aepsdk-core-ios.git", .upToNextMajor(from: "5.0.0")),
      .package(url: "https://github.com/adobe/aepsdk-edge-ios.git", .upToNextMajor(from: "5.0.0")),
      .package(url: "https://github.com/adobe/aepsdk-edgeidentity-ios.git", .upToNextMajor(from: "5.0.0"))
  ]
  ```

2. Add the `AEPCore`, `AEPEdge` and `AEPEdgeIdentity` products to your app target.

3. Import the Mobile Core and Edge libraries and register Edge Extension with MobileCore:

#### Swift
  ```swift
  // AppDelegate.swift
  import AEPCore
  import AEPEdge
  import AEPEdgeIdentity
  ```

  ```swift
  // AppDelegate.swift
  func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    MobileCore.registerExtensions([Identity.self, Edge.self], {
       MobileCore.configureWith(appId: "yourEnvironmentID")
     })
     ...
  }
  ```

#### Objective-C
  ```objectivec
  // AppDelegate.h
  @import AEPCore;
  @import AEPEdge;
  @import AEPEdgeIdentity;
  ```

  ```objectivec
  // AppDelegate.m
  - (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
      [AEPMobileCore registerExtensions:@[AEPMobileEdgeIdentity.class, AEPMobileEdge.class] completion:^{
      ...
    }];
    [AEPMobileCore configureWithAppId: @"yourEnvironmentID"];
    ...
  }
  ```
