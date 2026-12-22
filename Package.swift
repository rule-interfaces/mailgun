// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "mailgun",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Mailgun", targets: ["Mailgun"]),
        .library(name: "Mailgun HTTP Client", targets: ["Mailgun HTTP Client"]),
        .library(name: "Mailgun Sender", targets: ["Mailgun Sender"]),
        .library(name: "Mailgun Test Support", targets: ["Mailgun Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Mailgun HTTP Client: the region's origin and the Basic credentials over http-client"),
        .trait(name: "Mail", description: "Mailgun Sender: a Mail.Sender of mail over the interface", enabledTraits: ["HTTPClient"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "JSON", "Form", "Multipart"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_2183", "IETF_RFC_3986", "IETF_RFC_5322", "IETF_RFC_6838", "Domain"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros", "Domain"]),
        .package(url: "https://github.com/rule-codes/domain", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["JSON", "Form"]),
        .package(url: "https://github.com/rule-codes/mail", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/iana-media-types", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2045", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2183", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6838", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7578", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2046", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7617", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/model-context-protocol", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/command", branch: "main", traits: ["Interface"]),
    ],
    targets: [
        .target(
            name: "Mailgun",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON IETF RFC 2183", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON IETF RFC 5322", package: "json"),
                .product(name: "JSON IETF RFC 6838", package: "json"),
                .product(name: "JSON Domain", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Form Domain", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Domain", package: "domain"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "IANA Media Types", package: "iana-media-types"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 2183", package: "ietf-rfc-2183"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838"),
                .product(name: "IETF RFC 7578", package: "ietf-rfc-7578"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Mailgun HTTP Client",
            dependencies: [
                .target(name: "Mailgun"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 7617", package: "ietf-rfc-7617"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Mailgun Sender",
            dependencies: [
                .target(name: "Mailgun"),
                .target(name: "Mailgun HTTP Client"),
                .product(name: "Mail", package: "mail", condition: .when(traits: ["Mail"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 2046", package: "ietf-rfc-2046", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 2183", package: "ietf-rfc-2183", condition: .when(traits: ["Mail"])),
                .product(name: "Domain", package: "domain", condition: .when(traits: ["Mail"])),
            ]
        ),
        .target(
            name: "Mailgun Test Support",
            dependencies: [
                .target(name: "Mailgun"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .testTarget(
            name: "Mailgun Tests",
            dependencies: [
                .target(name: "Mailgun"),
                .target(name: "Mailgun HTTP Client"),
                .target(name: "Mailgun Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Email", package: "email"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 2183", package: "ietf-rfc-2183"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Model Context Protocol Server", package: "model-context-protocol"),
                .product(name: "Model Context Protocol Interface", package: "model-context-protocol"),
                .product(name: "Command", package: "command"),
                .product(name: "Command Interface", package: "command"),
            ]
        ),
        .testTarget(
            name: "Mailgun Sender Tests",
            dependencies: [
                .target(name: "Mailgun Sender"),
                .product(name: "Email", package: "email"),
                .product(name: "Mail", package: "mail", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 2046", package: "ietf-rfc-2046", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 2183", package: "ietf-rfc-2183", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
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
