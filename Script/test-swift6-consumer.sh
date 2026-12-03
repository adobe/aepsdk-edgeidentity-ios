#!/bin/bash
#
# Copyright 2026 Adobe. All rights reserved.
# This file is licensed to you under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License. You may obtain a copy
# of the License at http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software distributed under
# the License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR REPRESENTATIONS
# OF ANY KIND, either express or implied. See the License for the specific language
# governing permissions and limitations under the License.

# Builds a small Swift 6 package that uses this checkout of AEPEdgeIdentity and calls the public
# completion handler APIs with plain closures from @MainActor code.
# The completions are @preconcurrency @Sendable, so this must compile (warnings are fine).
# If a completion lost @Sendable, Swift 6 would infer main actor isolation and the app
# would crash at runtime when the SDK calls it on its own queue.

set -e

PROJECT_NAME=Swift6Consumer
DERIVED_DATA_PATH="${DERIVED_DATA_PATH:-build/swift6-consumer}"

rm -rf $PROJECT_NAME
mkdir -p $PROJECT_NAME/Sources/$PROJECT_NAME
cd $PROJECT_NAME

cat > Package.swift <<MANIFEST
// swift-tools-version:6.0
import PackageDescription
let package = Package(
    name: "$PROJECT_NAME",
    platforms: [.iOS(.v15), .tvOS(.v15)],
    products: [.library(name: "$PROJECT_NAME", targets: ["$PROJECT_NAME"])],
    dependencies: [
        .package(name: "aepsdk-edgeidentity-ios", path: "../")
    ],
    targets: [
        .target(
            name: "$PROJECT_NAME",
            dependencies: [
                .product(name: "AEPEdgeIdentity", package: "aepsdk-edgeidentity-ios")
            ],
            swiftSettings: [.swiftLanguageMode(.v6)])
    ]
)
MANIFEST

cat > Sources/$PROJECT_NAME/Swift6Consumer.swift <<'SOURCE'
import AEPEdgeIdentity
import Foundation

@MainActor
final class Swift6Consumer {
    var status = ""

    func start() {
        Identity.getExperienceCloudId { ecid, _ in
            let value = ecid ?? ""
            Task { @MainActor in self.status = value }
        }
        Identity.getUrlVariables { urlVariables, _ in
            let value = urlVariables ?? ""
            Task { @MainActor in self.status = value }
        }
        Identity.getIdentities { identityMap, _ in
            let value = identityMap?.isEmpty ?? true ? "empty" : "identities"
            Task { @MainActor in self.status = value }
        }
    }
}
SOURCE

for platform in "iOS Simulator" "tvOS Simulator"; do
    echo "############# Swift 6 consumer: $platform ###############"
    xcodebuild build -scheme $PROJECT_NAME -destination "generic/platform=$platform" -derivedDataPath "$DERIVED_DATA_PATH"
done

cd ..
rm -rf $PROJECT_NAME
