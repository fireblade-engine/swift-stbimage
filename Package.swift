// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Apple", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.3/CSTBImage_Apple.artifactbundle.zip", checksum: "d62ca7d559a030ee61275a74f9e2b0028f160858189d3199b02be108a20dafd9"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Linux", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.3/CSTBImage_Linux.artifactbundle.zip", checksum: "e340b096852ed594f4781ccebef1c9bac0f0f396c2b14a989185cfd637e3f658"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Windows", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.3/CSTBImage_Windows.artifactbundle.zip", checksum: "63d4b39fb404a14c505369d389af63da6f39b156867f61838e2e0dd3f451b08a"),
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
    platforms: platforms.isEmpty ? nil : platforms, // SwiftPM rejects an empty list
    products: [.library(name: "STBImage", targets: ["STBImage"])],
    targets: binaries + [
        .target(name: "STBImage", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "STBImageTests", dependencies: ["STBImage"], resources: [.copy("Fixtures")])
    ]
)
