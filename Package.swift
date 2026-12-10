// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "flatmap",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "FlatMap", targets: ["FlatMap"]),
        .library(name: "FlatMap Test Support", targets: ["FlatMap Test Support"]),
    ],
    targets: [
        .target(name: "FlatMap"),
        .target(
            name: "FlatMap Test Support",
            dependencies: [.target(name: "FlatMap")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "FlatMap Tests",
            dependencies: [
                .target(name: "FlatMap"),
                .target(name: "FlatMap Test Support"),
            ],
            path: "Tests/FlatMap Tests"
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
