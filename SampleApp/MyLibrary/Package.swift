// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "MyLibrary",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "MyLibrary",
            targets: ["MyLibrary"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", exact: "13.2.0"),
        .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-moloco.git", exact: "4.6.0")
    ],
    targets: [
        .target(
            name: "MyLibrary",
            dependencies: [
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
                .product(name: "MolocoAdapterTarget", package: "googleads-mobile-ios-mediation-moloco"),
            ]
        )
    ]
)
