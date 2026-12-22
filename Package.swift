// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SlidingTabbarController",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "SlidingTabbarController",
            targets: ["SlidingTabbarController"]
        )
    ],
    targets: [
        .target(
            name: "SlidingTabbarController",
            path: "Pod/Classes"
        )
    ]
)
