// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Apple", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.30.1/CSTBImage_Apple.zip", checksum: "fae365da6cca9dec66d5483eafc273851181f2233273f7f98cd8ed78f21e0f08"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Linux", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.30.1/CSTBImage_Linux.zip", checksum: "fac8c6450e1a5f998e854316bbd9643324e96ba7f594e597884561e4f1436c61"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CSTBImage_Windows", url: "https://github.com/fireblade-engine/swift-stbimage/releases/download/2.30.1/CSTBImage_Windows.zip", checksum: "0a4ddaf45e515078419ea5fb54199391baee6706b95c7d73b187d41b67c690aa"),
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
