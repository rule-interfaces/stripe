// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "stripe-api",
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
        .library(name: "Stripe Licensing", targets: ["Stripe Licensing"]),
        .library(name: "Stripe JS", targets: ["Stripe JS"]),
        .library(name: "Stripe Traffic", targets: ["Stripe Traffic"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Stripe HTTP Client: the origin, the bearer key and the version header over http-client"),
        .trait(
            name: "Licensing",
            description: "Stripe Licensing: the Checkout, Meter and Payouts of licensing over Stripe Checkout, Billing and Connect",
            enabledTraits: ["HTTPClient"]
        ),
        .trait(
            name: "Shop",
            description: "With Licensing, Stripe Licensing answers the purchases of Licensing Shop from Checkout Sessions and their webhook"
        ),
        .trait(
            name: "JS",
            description: "Stripe JS: a card form of Stripe.js on a page, with its script and the script element for js.stripe.com/v3"
        ),
        .trait(
            name: "Traffic",
            description: "Stripe Traffic: a product's checkouts, sales, refunds and fees for traffic, from Checkout Sessions and balance transactions",
            enabledTraits: ["HTTPClient"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/operation", branch: "main", traits: [.defaults, "Walk"]),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "Form", "JSON"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3986", "ISO_3166", "ISO_4217", "Macros"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros", "ISO_3166", "ISO_4217", "IETF_RFC_3986"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/signature", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-3166-2", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-4217", branch: "main"),
        .package(url: "https://github.com/rule-codes/money", branch: "main"),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["JSON", "Form"]),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6531", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/model-context-protocol", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/command", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/licensing", branch: "main", traits: [.defaults, .trait(name: "Shop", condition: .when(traits: ["Shop"]))]),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/sqlite", branch: "main", traits: ["SQL"]),
        .package(
            url: "https://github.com/rule-codes/html",
            branch: "main",
            traits: [.trait(name: "Site", condition: .when(traits: ["JS"]))]
        ),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(url: "https://github.com/rule-codes/either", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/traffic",
            branch: "main",
            traits: [.trait(name: "PostgreSQL", condition: .when(traits: ["Traffic"]))]
        ),
        .package(url: "https://github.com/rule-codes/postgresql", branch: "main", traits: ["Socket"]),
        .package(url: "https://github.com/rule-codes/iso-9075-2", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9075-3", branch: "main", traits: ["Interface"]),
    ],
    targets: [
        .target(
            name: "Stripe",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON ISO 3166", package: "json"),
                .product(name: "JSON ISO 4217", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Form ISO 3166", package: "form"),
                .product(name: "Form ISO 4217", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "ISO 3166-2", package: "iso-3166-2"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Signature", package: "signature"),
                .product(name: "Signature Timestamped", package: "signature"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Stripe HTTP Client",
            dependencies: [
                .target(name: "Stripe"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Stripe Licensing",
            dependencies: [
                .target(name: "Stripe"),
                .target(name: "Stripe HTTP Client"),
                .product(name: "Licensing", package: "licensing", condition: .when(traits: ["Licensing"])),
                .product(name: "Email", package: "email", condition: .when(traits: ["Licensing"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Licensing"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Licensing"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["Licensing"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["Licensing"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Licensing"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Licensing"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["Licensing"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Licensing"])),
                .product(name: "Either", package: "either", condition: .when(traits: ["Shop"])),
                .product(name: "Licensing Shop", package: "licensing", condition: .when(traits: ["Shop"])),
                .product(name: "Operation Walk", package: "operation", condition: .when(traits: ["Shop"])),
            ]
        ),
        .target(
            name: "Stripe JS",
            dependencies: [
                .target(name: "Stripe"),
                .product(name: "HTML Site", package: "html", condition: .when(traits: ["JS"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["JS"])),
            ]
        ),
        .target(
            name: "Stripe Traffic",
            dependencies: [
                .target(name: "Stripe"),
                .target(name: "Stripe HTTP Client"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Traffic"])),
                .product(name: "Either", package: "either", condition: .when(traits: ["Traffic"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Traffic"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Traffic"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["Traffic"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Traffic"])),
                .product(name: "ISO 4217", package: "iso-4217", condition: .when(traits: ["Traffic"])),
                .product(name: "Money", package: "money", condition: .when(traits: ["Traffic"])),
                .product(name: "Operation Walk", package: "operation", condition: .when(traits: ["Traffic"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["Traffic"])),
                .product(name: "Traffic", package: "traffic", condition: .when(traits: ["Traffic"])),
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
                .product(name: "Email", package: "email"),
                .product(name: "ISO 3166-2", package: "iso-3166-2"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "Model Context Protocol Server", package: "model-context-protocol"),
                .product(name: "Model Context Protocol Interface", package: "model-context-protocol"),
                .product(name: "Command", package: "command"),
                .product(name: "Command Interface", package: "command"),
                .product(name: "JSON", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "Stripe JS Tests",
            dependencies: [
                .target(name: "Stripe JS"),
                .target(name: "Stripe"),
                .product(name: "HTML Site", package: "html", condition: .when(traits: ["JS"])),
            ]
        ),
        .testTarget(
            name: "Stripe Licensing Tests",
            dependencies: [
                .target(name: "Stripe Licensing"),
                .target(name: "Stripe"),
                .target(name: "Stripe Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "Licensing", package: "licensing", condition: .when(traits: ["Licensing"])),
                .product(name: "Licensing Sale", package: "licensing", condition: .when(traits: ["Licensing"])),
                .product(name: "Licensing Schema", package: "licensing", condition: .when(traits: ["Licensing"])),
                .product(name: "Licensing Shop", package: "licensing", condition: .when(traits: ["Shop"])),
                .product(name: "Licensing Store", package: "licensing", condition: .when(traits: ["Licensing"])),
                .product(name: "SQLite", package: "sqlite", condition: .when(traits: ["Licensing"])),
                .product(name: "SQLite SQL", package: "sqlite", condition: .when(traits: ["Licensing"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["Licensing"])),
            ]
        ),
        .testTarget(
            name: "Stripe Traffic Tests",
            dependencies: [
                .target(name: "Stripe Traffic"),
                .target(name: "Stripe"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Traffic"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Traffic"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Traffic"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Traffic"])),
                .product(name: "ISO 4217", package: "iso-4217", condition: .when(traits: ["Traffic"])),
                .product(name: "ISO 9075-2", package: "iso-9075-2", condition: .when(traits: ["Traffic"])),
                .product(name: "ISO 9075-3", package: "iso-9075-3", condition: .when(traits: ["Traffic"])),
                .product(name: "Money", package: "money", condition: .when(traits: ["Traffic"])),
                .product(name: "Operation Walk", package: "operation", condition: .when(traits: ["Traffic"])),
                .product(name: "PostgreSQL", package: "postgresql", condition: .when(traits: ["Traffic"])),
                .product(name: "PostgreSQL SQL", package: "postgresql", condition: .when(traits: ["Traffic"])),
                .product(name: "PostgreSQL Test Support", package: "postgresql", condition: .when(traits: ["Traffic"])),
                .product(name: "Traffic", package: "traffic", condition: .when(traits: ["Traffic"])),
                .product(name: "Traffic PostgreSQL", package: "traffic", condition: .when(traits: ["Traffic"])),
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
