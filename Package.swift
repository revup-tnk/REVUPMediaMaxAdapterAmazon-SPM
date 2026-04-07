// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "REVUPMediaMaxAdapterAmazon",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "REVUPMediaMaxAdapterAmazon",
            targets: ["REVUPMediaMaxAdapterAmazonTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.5.1"),
    ],
    targets: [
        .target(
            name: "REVUPMediaMaxAdapterAmazonTarget",
            dependencies: [
                .target(name: "REVUPMediaMaxAdapterAmazon"),
                .target(name: "REVUPMediaMaxAdapterAmazonMediationAdapter"),
                .target(name: "DTBiOSSDK"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "REVUPMediaMaxAdapterAmazon",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.0.0/REVUPMediaMaxAdapterAmazon.zip",
            checksum: "66c81086ebeec4b12f5a975ec6deb7acb09054518faf9c0816d181dff4addd10"
        ),
        .binaryTarget(
            name: "REVUPMediaMaxAdapterAmazonMediationAdapter",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.0.0/AppLovinMediationAmazonAdMarketplaceAdapter.xcframework.zip",
            checksum: "4ef946e7aac3aef93d87f50af9baba1c8a84f7962ab1265793da6c2a22270aa0"
        ),
        .binaryTarget(
            name: "DTBiOSSDK",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.0.0/DTBiOSSDK.xcframework.zip",
            checksum: "ca1a08923bb911d481d0793980cc3723829bbab5135339d43ca33a8ea1f3d126"
        ),
    ]
)
