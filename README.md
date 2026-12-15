# swift-stbimage

[![license](https://img.shields.io/badge/license-MIT-brightgreen.svg)](LICENSE)
[![release](https://img.shields.io/github/v/release/fireblade-engine/swift-stbimage)](https://github.com/fireblade-engine/swift-stbimage/releases/latest)
[![build](https://github.com/fireblade-engine/swift-stbimage/actions/workflows/dependency.yml/badge.svg?branch=main)](https://github.com/fireblade-engine/swift-stbimage/actions/workflows/dependency.yml)

[stb_image and stb_image_write](https://github.com/nothings/stb), single-file image decoding and encoding libraries in C, as a Swift package with prebuilt static libraries. Developed and maintained as part of the [Fireblade Game Engine project](https://github.com/fireblade-engine).

---

## Installation

swift-stbimage requires Swift 6.2 or later and Swift Package Manager (SPM). It supports macOS, iOS, tvOS, and visionOS (arm64), Linux (x86_64), and Windows (x86_64).

Add it to your `Package.swift`:

```swift
// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyGame",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-stbimage.git", from: "2.34.0")
    ],
    targets: [
        .executableTarget(
            name: "MyGame",
            dependencies: [.product(name: "STBImage", package: "swift-stbimage")])
    ]
)
```

> [!IMPORTANT]
> Depend on a release, not on `main`: the prebuilt libraries are attached to releases only.

---

## Quickstart

The `STBImage` module is a small Swift API (`STBImage.load` and `STBImage.save`) over the C libraries. It decodes the formats stb_image reads and encodes PNG, JPEG, BMP, and TGA:

```swift
import Foundation
import STBImage

func roundTrip(through url: URL) throws -> STBImage.ImageResult {
    let pixels = Data(repeating: 255, count: 4 * 4 * 4)
    try STBImage.savePNG(path: url.path, width: 4, height: 4, channels: 4, pixels: pixels)
    return try STBImage.load(url: url, requiredChannels: 4)
}
```

The full API is documented in the [stb repository](https://github.com/nothings/stb).

---

## Versioning

Versions follow upstream: MAJOR.MINOR is the stb_image version, and PATCH is the revision of this package. stb has no tags, so the version is read from the header of the pinned stb commit, and each release names that exact upstream commit.

---

## Contributing

This project is maintained by [Christian Treffs](https://github.com/ctreffs). Report problems with the library itself [upstream](https://github.com/nothings/stb/issues), and problems with this package [here](https://github.com/fireblade-engine/swift-stbimage/issues).

How to build, test, update, and release it: [dependency repo guide](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

---

## License

The code in this repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

The packaged library keeps its own license, which your product must also follow: stb, MIT License or public domain (Unlicense), your choice, [LICENSES/stb.txt](LICENSES/stb.txt).
