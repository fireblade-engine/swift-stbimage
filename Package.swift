// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Apple", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.6/CSTBImage_Apple.artifactbundle.zip", checksum: "bbb48757d92054a36b5588bbc0218a7589c5b73ecd7ef15fda3d8ce5de4ee599"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Linux", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.6/CSTBImage_Linux.artifactbundle.zip", checksum: "acf2febe2b756de96d4d6181d79b42b6f05beff3d632b17681bafb2645c6277c"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Windows", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.6/CSTBImage_Windows.artifactbundle.zip", checksum: "b52b18727c528d18d61f3442494fa5a3b3d6f898c5190184a9c25b0ec0c290fd"),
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
