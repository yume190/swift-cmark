// swift-tools-version:5.4.0

import PackageDescription
import Foundation

let package = Package(
    name: "cmark-gfm",
    products: [
        .library(
            name: "cmark-gfm",
            targets: ["cmark-gfm_Aggregation"]
        ),
        .library(
            name: "cmark-gfm-extensions",
            targets: ["cmark-gfm-extensions_Aggregation"]
        ),
        .executable(
            name: "cmark-gfm-bin",
            targets: ["cmark-gfm-bin"]
        ),
        .executable(
            name: "api_test",
            targets: ["api_test"]
        )
    ],
    targets: [
        .target(
            name: "cmark-gfm_Aggregation",
            dependencies: [.target(name: "cmark-gfm")]
        ),
        .binaryTarget(
            name: "cmark-gfm",
            url: "https://github.com/yume190/swift-cmark/releases/download/yume190-swift-cmark-Release-/cmark_gfm.xcframework.zip",
            checksum: "0404f179dfd3bec6a5e1667c2a7be213cbeb260ab13d48a89bd6bca97b7576cd"
        ),
        .target(
            name: "cmark-gfm-extensions_Aggregation",
            dependencies: [.target(name: "cmark-gfm-extensions"), "cmark-gfm_Aggregation"]
        ),
        .binaryTarget(
            name: "cmark-gfm-extensions",
            url: "https://github.com/yume190/swift-cmark/releases/download/yume190-swift-cmark-Release-/cmark_gfm_extensions.xcframework.zip",
            checksum: "4646e8d9ef4d0353a7fb04ab1e6f9bea5e4654f5750a63c0dd15cf7084b63ee4"
        ),
        .executableTarget(
            name: "cmark-gfm-bin",
            dependencies: ["cmark-gfm_Aggregation", "cmark-gfm-extensions_Aggregation"],
            path: "Executables/cmark-gfm-bin"
        ),
        .executableTarget(
            name: "api_test",
            dependencies: ["cmark-gfm_Aggregation", "cmark-gfm-extensions_Aggregation"],
            path: "Executables/api_test"
        )
    ]
)