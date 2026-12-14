// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Apple", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.2/CSTBImage_Apple.artifactbundle.zip", checksum: "e4e44ae3fcb1a39d1a9b83082a94ddceb499620e0e2df7cc01f7c6e4e48f6556"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Linux", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.2/CSTBImage_Linux.artifactbundle.zip", checksum: "4f568a31a9f0ec7ca07bbdab5e00cb79428b0ab60cbe0e036009d7c5991b4ecf"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Windows", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.2/CSTBImage_Windows.artifactbundle.zip", checksum: "b84f67cf4019e19e64d31e020910b575882fcae8f97db1e66aef1ed61d67b9d2"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// BEGIN PLATFORMS (written by the shared-actions manifest writer from its platforms.json; empty on main)
let platforms: [SupportedPlatform] = [.macOS("15.0"), .iOS("18.0"), .tvOS("26.0"), .visionOS("26.0")]
// END PLATFORMS

let package = Package(
    name: "swift-stbimage",
    platforms: platforms,
    products: [.library(name: "STBImage", targets: ["STBImage"])],
    targets: binaries + [
        .target(name: "STBImage", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "STBImageTests", dependencies: ["STBImage"], resources: [.copy("Fixtures")])
    ]
)
