// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "itu-r-bt",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ITU R BT", targets: ["ITU R BT"]),
        .library(name: "ITU R BT Test Support", targets: ["ITU R BT Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/itu-r", branch: "main")
    ],
    targets: [
        .target(
            name: "ITU R BT",
            dependencies: [
                .product(name: "ITU R", package: "itu-r")
            ],
            linkerSettings: [.linkedLibrary("m", .when(platforms: [.linux]))]
        ),
        .target(
            name: "ITU R BT Test Support",
            dependencies: [.target(name: "ITU R BT")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "ITU R BT Tests",
            dependencies: [
                .target(name: "ITU R BT"),
                .target(name: "ITU R BT Test Support"),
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
