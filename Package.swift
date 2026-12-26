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
        .library(name: "Mailgun Arguments", targets: ["Mailgun Arguments"]),
        .library(name: "Mailgun HTTP Client", targets: ["Mailgun HTTP Client"]),
        .library(name: "Mailgun Sender", targets: ["Mailgun Sender"]),
        .library(name: "Mailgun Test Support", targets: ["Mailgun Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Mailgun HTTP Client: the region's origin and the Basic credentials over http-client"),
        .trait(name: "Mail", description: "Mailgun Sender: a Mail.Sender of mail over the interface", enabledTraits: ["HTTPClient"]),
        .trait(name: "Generator", description: "Mailgun Generator: writes Sources/Mailgun/Generated from the pinned descriptions"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "JSON", "Form", "Multipart", "Arguments"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_9562", "Macros"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3986", "JSON", "Macros"]),
        .package(url: "https://github.com/rule-codes/domain", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["JSON", "Form"]),
        .package(url: "https://github.com/rule-codes/mail", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2045", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2183", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6838", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2046", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7617", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
        .package(url: "https://github.com/rule-codes/model-context-protocol", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/command", branch: "main", traits: ["Interface"]),
    ],
    targets: [
        .target(
            name: "Mailgun Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
            ]
        ),
        .target(
            name: "Mailgun Contracts 1",
            dependencies: [
                .target(name: "Mailgun Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Mailgun Contracts 2",
            dependencies: [
                .target(name: "Mailgun Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
            ]
        ),
        .target(
            name: "Mailgun",
            dependencies: [
                .target(name: "Mailgun Types"),
                .target(name: "Mailgun Contracts 1"),
                .target(name: "Mailgun Contracts 2"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Domain", package: "domain"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Mailgun Arguments",
            dependencies: [
                .target(name: "Mailgun"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form JSON", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Arguments", package: "http-router"),
                .product(name: "JSON", package: "json"),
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
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP Router Multipart", package: "http-router", condition: .when(traits: ["Mail"])),
            ]
        ),
        .target(
            name: "Mailgun Test Support",
            dependencies: [
                .target(name: "Mailgun"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "Mailgun Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Mailgun Tests",
            dependencies: [
                .target(name: "Mailgun"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Email", package: "email"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
            ]
        ),
        .testTarget(
            name: "Mailgun HTTP Client Tests",
            dependencies: [
                .target(name: "Mailgun"),
                .target(name: "Mailgun HTTP Client"),
                .target(name: "Mailgun Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .testTarget(
            name: "Mailgun Test Support Tests",
            dependencies: [
                .target(name: "Mailgun"),
                .target(name: "Mailgun Arguments"),
                .target(name: "Mailgun Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Command", package: "command"),
                .product(name: "Command Interface", package: "command"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "Model Context Protocol Interface", package: "model-context-protocol"),
                .product(name: "Model Context Protocol Server", package: "model-context-protocol"),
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
