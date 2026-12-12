// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "stripe",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Stripe", targets: ["Stripe"]),
        .library(name: "Stripe HTTP Client", targets: ["Stripe HTTP Client"]),
        .library(name: "Stripe Test Support", targets: ["Stripe Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Stripe HTTP Client: the origin, the bearer key and the version header over http-client")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/operation", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "Form", "JSON"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["ISO_4217", "IETF_RFC_3986"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["ISO_4217", "IETF_RFC_3986"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-4217", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/mcp", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/command", branch: "main", traits: ["Interface"]),
    ],
    targets: [
        .target(
            name: "Stripe",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "HTTP", package: "http-router"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON ISO 4217", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Form ISO 4217", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Stripe HTTP Client",
            dependencies: [
                .target(name: "Stripe"),
                .product(name: "HTTP", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Stripe Test Support",
            dependencies: [
                .target(name: "Stripe"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .testTarget(
            name: "Stripe Tests",
            dependencies: [
                .target(name: "Stripe"),
                .target(name: "Stripe HTTP Client"),
                .target(name: "Stripe Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "HTTP", package: "http-router"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "MCP", package: "mcp"),
                .product(name: "MCP Interface", package: "mcp"),
                .product(name: "Command", package: "command"),
                .product(name: "Command Interface", package: "command"),
                .product(name: "JSON", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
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
