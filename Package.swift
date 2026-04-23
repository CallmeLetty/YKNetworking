// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "YKNetworking",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8),
    ],
    products: [
        .library(
            name: "YKNetworking",
            targets: ["YKNetworking"]
        ),
        .executable(
            name: "YKNetworkingSmoke",
            targets: ["YKNetworkingSmoke"]
        ),
    ],
    targets: [
        .target(
            name: "YKNetworking",
            linkerSettings: [
                .linkedFramework("Network"),
            ]
        ),
        .executableTarget(
            name: "YKNetworkingSmoke",
            dependencies: ["YKNetworking"],
            path: "Sources/YKNetworkingSmoke"
        ),
        .testTarget(
            name: "YKNetworkingTests",
            dependencies: ["YKNetworking"]
        ),
    ]
)
