// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Apple", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.1/CSTBImage_Apple.zip", checksum: "684de94cc6ea3ce8df143794e9cb445b88399ad1f7e1a5fae3a6af208864ca12"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Linux", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.1/CSTBImage_Linux.zip", checksum: "894b3bd80b71173df0386392be3e0f5dfa9f214b232e175081eed05240147d3b"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Windows", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.1/CSTBImage_Windows.zip", checksum: "14666880b457d39f5fe044901f9d615197a3b8bd1b6862d7fdfeef895abe740f"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

let package = Package(
    name: "swift-stbimage",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v26), .visionOS(.v26)],
    products: [.library(name: "STBImage", targets: ["STBImage"])],
    targets: binaries + [
        .target(name: "STBImage", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "STBImageTests", dependencies: ["STBImage"], resources: [.copy("Fixtures")])
    ]
)
