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
            url: "https://github.com/yume190/swift-cmark/releases/download/0.6.0/cmark_gfm.xcframework.zip",
            checksum: "3a84ab8748db6895cb72de547731c55ffd6bfc541193a13e6729074c3ca88fdc"
        ),
        .target(
            name: "cmark-gfm-extensions_Aggregation",
            dependencies: [.target(name: "cmark-gfm-extensions"), "cmark-gfm_Aggregation"]
        ),
        .binaryTarget(
            name: "cmark-gfm-extensions",
            url: "https://github.com/yume190/swift-cmark/releases/download/0.6.0/cmark_gfm_extensions.xcframework.zip",
            checksum: "92d3cfb412e222705cde7fa2b8e038812630aa6c459c9ccf8cd6b927c1d5992f"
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