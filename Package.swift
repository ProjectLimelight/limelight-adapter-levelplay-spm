// swift-tools-version:5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LimelightSDKLevelPlayAdapter",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "LimelightSDKLevelPlayAdapter",
            targets: ["LimelightSDKLevelPlayAdapterResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/ProjectLimelight/limelight-sdk-spm.git", .upToNextMajor(from: "1.4.20")),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", .upToNextMajor(from: "9.3.0")),
    ],
    targets: [
        .binaryTarget(
            name: "LimelightSDKLevelPlayAdapter",
            url: "https://limelight-sdk.s3.amazonaws.com/iOS/LimelightSDKLevelPlayAdapter/1.4.20/LimelightSDKLevelPlayAdapter.xcframework.zip",
            checksum: "3f155e6797f92c48681565a813fe9d3b2b338436a5451fac5988fd981b2c9e3b"
        ),
        .target(
            name: "LimelightSDKLevelPlayAdapterResources",
            dependencies: [
                .target(name: "LimelightSDKLevelPlayAdapter"),
                .product(name: "LimelightSDK", package: "limelight-sdk-spm"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
            ]
        ),
    ]
)
