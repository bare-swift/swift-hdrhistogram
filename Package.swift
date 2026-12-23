// swift-tools-version: 6.4
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// Copyright (c) 2026 The bare-swift Project Authors.

import PackageDescription

let package = Package(
    name: "swift-hdrhistogram",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "HdrHistogram", targets: ["HdrHistogram"])
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-docc-plugin.git", from: "1.4.0")
    ],
    targets: [
        .target(
            name: "HdrHistogram",
            linkerSettings: [
                // Double.rounded() and squareRoot() lower to libm. Without
                // Foundation nothing else links libm on Linux, so an executable
                // that uses HdrHistogram fails to link (RFC-0058).
                .linkedLibrary("m", .when(platforms: [.linux, .android]))
            ]
        ),
        .testTarget(
            name: "HdrHistogramTests",
            dependencies: ["HdrHistogram"],
            resources: [.copy("../Vectors")]
        )
    ]
)
