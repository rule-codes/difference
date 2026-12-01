// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "difference",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Difference", targets: ["Difference"]),

        .library(
            name: "Difference Foundation Integration",
            targets: ["Difference Foundation Integration"]
        ),
        .library(name: "Difference Test Support", targets: ["Difference Test Support"]),
    ],
    traits: [
        .trait(name: "Tagged", description: "Tagged integration")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/addition",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/subtraction",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/magnitude",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/polarity",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/carrier",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/property",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Difference",
            dependencies: [
                .product(name: "Addition", package: "addition"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Polarity", package: "polarity"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Property", package: "property"),
            ],
            path: "Sources/Difference",
            swiftSettings: [
                .define(
                    "SYNCHRONIZATION_AVAILABLE",
                    .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux, .windows])
                )
            ]
        ),

        .target(
            name: "Difference Foundation Integration",
            dependencies: [
                .target(name: "Difference")
            ],
            path: "Sources/Difference Foundation Integration"
        ),
        .target(
            name: "Difference Test Support",
            dependencies: [
                .target(name: "Difference")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Difference Tests",
            dependencies: [
                .target(name: "Difference"),
                .product(name: "Addition", package: "addition"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Property", package: "property"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Polarity", package: "polarity"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "Difference Test Support"),
            ],
            path: "Tests/Difference Tests",
            resources: [.copy("Fixtures")],
            swiftSettings: [
                .define(
                    "SYNCHRONIZATION_AVAILABLE",
                    .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux, .windows])
                )
            ]
        ),
        .testTarget(
            name: "Difference Checked Arithmetic Migration Tests",
            dependencies: [
                .target(name: "Difference")
            ],
            path: "Tests/Difference Checked Arithmetic Migration Tests"
        ),
        .testTarget(
            name: "Difference Hash Migration Tests",
            dependencies: [
                .target(name: "Difference")
            ],
            path: "Tests/Difference Hash Migration Tests"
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
