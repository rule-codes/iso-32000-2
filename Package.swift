// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iso-32000-2",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ISO 32000-2", targets: ["ISO 32000-2"]),
        .library(name: "ISO 32000-2 Flate", targets: ["ISO 32000-2 Flate"]),
        .library(name: "ISO 32000-2 Terms and definitions", targets: ["ISO 32000-2 Terms and definitions"]),
        .library(name: "ISO 32000-2 Syntax", targets: ["ISO 32000-2 Syntax"]),
        .library(name: "ISO 32000-2 Graphics", targets: ["ISO 32000-2 Graphics"]),
        .library(name: "ISO 32000-2 Text", targets: ["ISO 32000-2 Text"]),
        .library(name: "ISO 32000-2 Interactive features", targets: ["ISO 32000-2 Interactive features"]),
        .library(name: "ISO 32000-2 Document interchange", targets: ["ISO 32000-2 Document interchange"]),
        .library(name: "ISO 32000-2 Character sets and encodings", targets: ["ISO 32000-2 Character sets and encodings"]),
    ],
    traits: [
        .trait(
            name: "Flate",
            description: "ISO 32000-2 Flate: FlateDecode stream compression, from ietf-rfc-1950."
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/iso-32000",
            branch: "main",
            traits: [.trait(name: "Flate", condition: .when(traits: ["Flate"]))]
        )
    ],
    targets: [
        .target(
            name: "ISO 32000-2",
            dependencies: [
                .product(name: "ISO 32000", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Flate",
            dependencies: [
                .product(name: "ISO 32000 Flate", package: "iso-32000", condition: .when(traits: ["Flate"]))
            ]
        ),
        .target(
            name: "ISO 32000-2 Terms and definitions",
            dependencies: [
                .product(name: "ISO 32000 3 Terms and definitions", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Syntax",
            dependencies: [
                .product(name: "ISO 32000 7 Syntax", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Graphics",
            dependencies: [
                .product(name: "ISO 32000 8 Graphics", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Text",
            dependencies: [
                .product(name: "ISO 32000 9 Text", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Interactive features",
            dependencies: [
                .product(name: "ISO 32000 12 Interactive features", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Document interchange",
            dependencies: [
                .product(name: "ISO 32000 14 Document interchange", package: "iso-32000")
            ]
        ),
        .target(
            name: "ISO 32000-2 Character sets and encodings",
            dependencies: [
                .product(name: "ISO 32000 Annex D", package: "iso-32000")
            ]
        ),
        .testTarget(
            name: "ISO 32000-2 Tests",
            dependencies: [
                .target(name: "ISO 32000-2 Syntax"),
                .target(name: "ISO 32000-2 Terms and definitions"),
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
