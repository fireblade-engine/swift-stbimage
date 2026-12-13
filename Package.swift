// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Apple", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.0/CSTBImage_Apple.zip", checksum: "cf6974e14339d5aed2d3dfbe25a801a81f01798cc587e00130b8213d177ff5f9"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Linux", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.0/CSTBImage_Linux.zip", checksum: "6b4313af107e1ad40bd7a29dfdc893c0af15b735f4e7dc83792062be5db31d0c"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Windows", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.34.0/CSTBImage_Windows.zip", checksum: "d956ceaf199a4c75fcaa87a75f7b83dd4eaecd0bc26aba7a17d3688cb72ed740"),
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
