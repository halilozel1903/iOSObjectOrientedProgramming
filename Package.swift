// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "ObjectOrientedProgramming",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .watchOS(.v10),
        .visionOS(.v1),
    ],
    products: [
        .library(
            name: "ObjectOrientedProgramming",
            targets: ["ObjectOrientedProgramming"]
        )
    ],
    targets: [
        .target(
            name: "ObjectOrientedProgramming",
            swiftSettings: [
                .swiftLanguageMode(.v6),
                .enableUpcomingFeature("ExistentialAny"),
            ]
        ),
        .testTarget(
            name: "ObjectOrientedProgrammingTests",
            dependencies: ["ObjectOrientedProgramming"],
            swiftSettings: [
                .swiftLanguageMode(.v6),
                .enableUpcomingFeature("ExistentialAny"),
            ]
        ),
    ]
)
