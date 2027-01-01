// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ascii",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ASCII", targets: ["ASCII"]),
        .library(name: "ASCII Grammar", targets: ["ASCII Grammar"]),
        .library(name: "ASCII Decimal Machine", targets: ["ASCII Decimal Machine"]),
        .library(name: "ASCII Parser Test Support", targets: ["ASCII Parser Test Support"]),
    ],
    traits: [
        .trait(name: "Coder", description: "Absorbed Coder integration", enabledTraits: ["Parser"]),
        .trait(name: "Parser", description: "Absorbed Parser integration"),
        .trait(name: "Serializer", description: "Absorbed Serializer integration"),
        .trait(
            name: "Binary",
            description: "ASCII Decimal Machine and the binary parser machine only it needs"
        ),
    ],
    dependencies: [

        .package(url: "https://github.com/rule-codes/carrier", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/binary",
            branch: "main",
            traits: [
                .trait(name: "Serializer", condition: .when(traits: ["Serializer"])),
                .trait(name: "Parser", condition: .when(traits: ["Binary"])),
            ]
        ),
        .package(url: "https://github.com/rule-codes/checkpoint", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/coder",
            branch: "main",
            traits: [
                .trait(name: "Carrier", condition: .when(traits: ["Coder"])),
                .trait(name: "Map", condition: .when(traits: ["Coder"])),
            ]
        ),
        .package(url: "https://github.com/rule-codes/cursor", branch: "main"),
        .package(url: "https://github.com/rule-codes/either", branch: "main"),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main"),
        .package(url: "https://github.com/rule-codes/map", branch: "main"),
        .package(url: "https://github.com/rule-codes/radix", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main",
            traits: [
                .trait(name: "Map", condition: .when(traits: ["Parser", "Coder"])),
                .trait(name: "IteratorLeaves", condition: .when(traits: ["Parser", "Coder"])),
                .trait(name: "Product", condition: .when(traits: ["Parser", "Coder"])),
                .trait(name: "Skip", condition: .when(traits: ["Parser", "Coder"])),
                .trait(name: "Append", condition: .when(traits: ["Parser", "Coder"])),
                .trait(name: "Either", condition: .when(traits: ["Parser", "Coder"])),
                .trait(name: "Iterator", condition: .when(traits: ["Parser", "Coder"])),
            ]
        ),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/random", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "ASCII Decimal Machine",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Binary", package: "binary", condition: .when(traits: ["Binary"])),
                .product(name: "Binary Parser", package: "binary", condition: .when(traits: ["Binary"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Binary"])),
            ]
        ),
        .testTarget(
            name: "ASCII Decimal Machine Tests",
            dependencies: [
                .target(name: "ASCII Decimal Machine"),
                .product(name: "Binary", package: "binary", condition: .when(traits: ["Binary"])),
                .product(
                    name: "Binary Parser",
                    package: "binary",
                    condition: .when(traits: ["Binary"])
                ),
            ]
        ),
        .target(
            name: "ASCII",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Carrier", package: "carrier"),
            ]
        ),
        .target(
            name: "ASCII Grammar",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Checkpoint", package: "checkpoint"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
                .product(name: "Cursor", package: "cursor"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Parser", package: "parser"),
                .product(name: "Radix", package: "radix"),
                .product(
                    name: "Serializer",
                    package: "serializer",
                    condition: .when(traits: ["Coder", "Serializer"])
                ),
            ]
        ),
        .testTarget(
            name: "ASCII Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "ASCII Grammar Tests",
            dependencies: [
                .target(name: "ASCII Grammar"),
                .target(name: "ASCII Parser Test Support"),
                .product(
                    name: "Binary",
                    package: "binary",
                    condition: .when(traits: ["Serializer"])
                ),
                .product(name: "Byte", package: "byte"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
                .product(name: "Cursor", package: "cursor"),
                .product(name: "Either", package: "either"),
                .product(name: "Map", package: "map", condition: .when(traits: ["Coder"])),
                .product(name: "Parser", package: "parser"),
                .product(name: "Radix", package: "radix"),
                .product(
                    name: "Serializer",
                    package: "serializer",
                    condition: .when(traits: ["Coder", "Serializer"])
                ),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Coder"])),
                .product(name: "Random", package: "random", condition: .when(traits: ["Parser"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .target(
            name: "ASCII Parser Test Support",
            dependencies: [
                .target(name: "ASCII Grammar")
            ],
            path: "Tests/ASCII Parser Test Support"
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
