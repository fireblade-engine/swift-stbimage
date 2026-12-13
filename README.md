# swift-stbimage

[stb_image](https://github.com/nothings/stb) and `stb_image_write` as a Swift package with prebuilt static libraries, for the [Fireblade](https://github.com/fireblade-engine) engine.

```swift
.package(url: "https://github.com/fireblade-engine/swift-stbimage.git", exact: "<version>")
// product: "STBImage"
```

Depend on a release: `main` cannot be built as a package, because its prebuilt archives are attached to releases only. Versions follow upstream: `2.30.x` packages stb_image v2.30, and each release names the exact upstream commit.

This repo is built to the fireblade-engine dependency repo blueprint; how to update, release and build it locally: [shared-actions/docs/dependency-repos.md](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).
