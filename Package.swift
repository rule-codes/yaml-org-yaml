// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "yaml-org-yaml",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "YAML Org YAML", targets: ["YAML Org YAML"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/graph",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/lexer",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/index",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "YAML Org YAML",
            dependencies: [
                .product(name: "Graph", package: "graph"),
                .product(name: "Lexer", package: "lexer"),
                .product(name: "Index", package: "index"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/YAML Org YAML"
        ),
        .testTarget(
            name: "YAML Org YAML Tests",
            dependencies: [.target(name: "YAML Org YAML")],
            path: "Tests/YAML Org YAML Tests"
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
