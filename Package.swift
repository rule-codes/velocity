// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "velocity",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Velocity", targets: ["Velocity"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/space", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Quantity"]),
    ],
    targets: [
        .target(
            name: "Velocity",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Space", package: "space"),
                .product(name: "Time Quantity", package: "time"),
            ]
        ),
        .testTarget(
            name: "Velocity Tests",
            dependencies: [
                .target(name: "Velocity")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
