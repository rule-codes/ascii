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
        .library(name: "ASCII Decimal Machine", targets: ["ASCII Decimal Machine"]),
        .library(name: "ASCII Foundation Integration", targets: ["ASCII Foundation Integration"]),
        .library(name: "ASCII Test Support", targets: ["ASCII Test Support"]),
        .library(name: "ASCII Parser Test Support", targets: ["ASCII Parser Test Support"]),
        .library(name: "ASCII Serializer Test Support", targets: ["ASCII Serializer Test Support"]),
    ],
    traits: [
        .trait(name: "Coder", description: "Absorbed Coder integration", enabledTraits: ["Parser"]),
        .trait(name: "Parser", description: "Absorbed Parser integration"),
        .trait(name: "Serializer", description: "Absorbed Serializer integration"),
        .trait(
            name: "ASCIIDecimalMachine",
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
                .trait(name: "Parser", condition: .when(traits: ["ASCIIDecimalMachine"])),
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
    ],
    targets: [
        .target(
            name: "ASCII Decimal Machine",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Binary Machine", package: "binary", condition: .when(traits: ["ASCIIDecimalMachine"])),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .testTarget(
            name: "ASCII Decimal Machine Tests",
            dependencies: [
                .target(name: "ASCII Decimal Machine"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Binary Machine", package: "binary", condition: .when(traits: ["ASCIIDecimalMachine"])),
            ]
        ),
        .target(
            name: "ASCII",
            dependencies: [
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Checkpoint", package: "checkpoint"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Cursor", package: "cursor"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Parser", package: "parser"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Sources/ASCII"
        ),

        .target(
            name: "ASCII Foundation Integration",
            dependencies: [
                .target(name: "ASCII")
            ],
            path: "Sources/ASCII Foundation Integration"
        ),
        .target(
            name: "ASCII Test Support",
            dependencies: [
                .target(name: "ASCII")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "ASCII Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .target(name: "ASCII Test Support"),
                .target(name: "ASCII Foundation Integration"),
            ],
            path: "Tests/ASCII Tests"
        ),
        .testTarget(
            name: "ASCII Grammar Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Checkpoint", package: "checkpoint"),
                .product(name: "Parser", package: "parser"),
            ]
        ),
        .testTarget(
            name: "Consolidated ASCII Carrier Tests",
            dependencies: [
                .target(name: "ASCII"), .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Consolidated swift-ascii-carrier"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-parser ASCII Binary Parser Tests",
            dependencies: [
                .target(name: "ASCII"), .target(name: "ASCII Parser Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor"),
            ],
            path: "Tests/Absorbed/swift-ascii-parser/ASCII Binary Parser Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-parser ASCII Decimal Parser Tests",
            dependencies: [
                .target(name: "ASCII"), .target(name: "ASCII Parser Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor"),
            ],
            path: "Tests/Absorbed/swift-ascii-parser/ASCII Decimal Parser Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-parser ASCII Hexadecimal Parser Tests",
            dependencies: [
                .target(name: "ASCII"), .target(name: "ASCII Parser Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor"),
            ],
            path: "Tests/Absorbed/swift-ascii-parser/ASCII Hexadecimal Parser Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-parser ASCII Octal Parser Tests",
            dependencies: [
                .target(name: "ASCII"), .target(name: "ASCII Parser Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor"),
            ],
            path: "Tests/Absorbed/swift-ascii-parser/ASCII Octal Parser Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-parser ASCII Parser Standard Library Integration Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
            ],
            path:
                "Tests/Absorbed/swift-ascii-parser/ASCII Parser Standard Library Integration Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-parser Declarative Parser Syntax Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor"),
                .product(name: "Either", package: "either"),
                .product(name: "Parser", package: "parser"),
            ],
            path: "Tests/Absorbed/swift-ascii-parser/Declarative Parser Syntax Tests"
        ),
        .target(
            name: "ASCII Parser Test Support",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor"),
            ],
            path: "Tests/Absorbed/swift-ascii-parser/Support"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-serializer ASCII Binary Serializer Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Tests/Absorbed/swift-ascii-serializer/ASCII Binary Serializer Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-serializer ASCII Decimal Serializer Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Tests/Absorbed/swift-ascii-serializer/ASCII Decimal Serializer Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-serializer ASCII Hexadecimal Serializer Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Tests/Absorbed/swift-ascii-serializer/ASCII Hexadecimal Serializer Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-serializer ASCII Octal Serializer Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Tests/Absorbed/swift-ascii-serializer/ASCII Octal Serializer Tests"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-serializer Serializable ASCII Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Tests/Absorbed/swift-ascii-serializer/Serializable ASCII Tests"
        ),
        .target(
            name: "ASCII Serializer Test Support",
            dependencies: [.target(name: "ASCII")],
            path: "Tests/Absorbed/swift-ascii-serializer/Support"
        ),
        .testTarget(
            name: "Absorbed swift-ascii-coder ASCII Decimal Coder Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Cursor", package: "cursor"),
                .product(name: "Parser", package: "parser"),
                .product(name: "Serializer", package: "serializer"),
            ],
            path: "Tests/Absorbed/swift-ascii-coder/ASCII Decimal Coder Tests"
        ),
        .testTarget(
            name: "Absorbed swift-carrier-coder Carrier Coder Tests",
            dependencies: [
                .target(name: "ASCII"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Cursor", package: "cursor"), .product(name: "Map", package: "map"),
                .product(name: "Parser", package: "parser"),
                .product(name: "Serializer", package: "serializer"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Absorbed/swift-carrier-coder/Carrier Coder Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin].contains(target.type) {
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
