import CSTBImage
import Foundation

/// High-level Swift wrapper around the `stb_image` C library for decoding and encoding images (PNG, JPEG, etc.).
public enum STBImage {
    /// Decoded image result containing dimensions and raw pixel byte data.
    public struct ImageResult: Sendable {
        /// Image width in pixels.
        public let width: Int
        /// Image height in pixels.
        public let height: Int
        /// Number of channels per pixel (e.g. 4 for RGBA).
        public let channels: Int
        /// Raw pixel byte data.
        public let pixels: Data

        /// Initializes an image result instance.
        public init(width: Int, height: Int, channels: Int, pixels: Data) {
            self.width = width
            self.height = height
            self.channels = channels
            self.pixels = pixels
        }
    }

    /// Error types that can occur during image decoding or encoding operations.
    public enum Error: Swift.Error, Equatable {
        /// The provided input data buffer was empty or invalid.
        case invalidData
        /// The image decoding operation failed.
        case decodingFailed
        /// The image PNG encoding operation failed.
        case encodingFailed
    }

    /// Decodes an image from raw memory buffer into RGBA8 bytes.
    ///
    /// - Parameters:
    ///   - data: Data buffer containing image file bytes (PNG, JPEG, etc.).
    ///   - requiredChannels: Number of desired components per pixel (defaults to 4 for RGBA).
    /// - Returns: An ``ImageResult`` containing image dimensions and raw pixel bytes.
    public static func load(data: Data, requiredChannels: Int = 4) throws -> ImageResult {
        guard !data.isEmpty else {
            throw Error.invalidData
        }

        let rawResult = data.withUnsafeBytes { buffer in
            let basePointer = buffer.bindMemory(to: UInt8.self).baseAddress
            return cstb_load_from_memory(basePointer, buffer.count, Int32(requiredChannels))
        }

        guard let pixelPointer = rawResult.pixels, rawResult.width > 0, rawResult.height > 0 else {
            throw Error.decodingFailed
        }

        defer {
            cstb_free(pixelPointer)
        }

        let byteCount = Int(rawResult.width * rawResult.height * rawResult.channels)
        let pixelData = Data(bytes: pixelPointer, count: byteCount)

        return ImageResult(
            width: Int(rawResult.width),
            height: Int(rawResult.height),
            channels: Int(rawResult.channels),
            pixels: pixelData
        )
    }

    /// Decodes an image file at the specified file URL into RGBA8 bytes.
    ///
    /// - Parameters:
    ///   - url: File URL referencing the image file.
    ///   - requiredChannels: Number of desired components per pixel (defaults to 4 for RGBA).
    /// - Returns: An ``ImageResult`` containing image dimensions and raw pixel bytes.
    public static func load(url: URL, requiredChannels: Int = 4) throws -> ImageResult {
        let data = try Data(contentsOf: url)
        return try load(data: data, requiredChannels: requiredChannels)
    }

    /// Encodes raw pixel byte data in the specified image format and writes it directly to disk.
    ///
    /// - Parameters:
    ///   - path: File system target path string.
    ///   - width: Image width in pixels.
    ///   - height: Image height in pixels.
    ///   - channels: Number of channels per pixel (e.g., 4 for RGBA, 3 for RGB, 1 for Grayscale).
    ///   - pixels: Raw pixel byte data.
    ///   - format: Image format to encode into (defaults to `.png`).
    ///   - quality: JPEG quality setting between 1 and 100 (defaults to 90).
    ///   - strideInBytes: Optional byte stride per row (0 defaults to `width * channels`).
    public static func save(
        path: String,
        width: Int,
        height: Int,
        channels: Int,
        pixels: Data,
        format: ImageFormat = .png,
        quality: Int = 90,
        strideInBytes: Int = 0
    ) throws {
        guard !path.isEmpty, width > 0, height > 0, channels > 0, !pixels.isEmpty else {
            throw Error.invalidData
        }

        // Ensure target directory exists before writing
        let parentDir = URL(fileURLWithPath: path).deletingLastPathComponent().path
        if !parentDir.isEmpty, !FileManager.default.fileExists(atPath: parentDir) {
            try FileManager.default.createDirectory(
                atPath: parentDir,
                withIntermediateDirectories: true,
                attributes: nil
            )
        }

        if format == .raw {
            try pixels.write(to: URL(fileURLWithPath: path))
            return
        }

        // stb only encodes: on Windows, programs started meanwhile inherit a file that stb opens and keep it locked.
        var file = Data()
        let append: @convention(c) (UnsafeMutableRawPointer?, UnsafeMutableRawPointer?, Int32) -> Void = { file, bytes, count in
            guard let file, let bytes else { return }
            file.assumingMemoryBound(to: Data.self).pointee.append(Data(bytes: bytes, count: Int(count)))
        }
        let success = withUnsafeMutablePointer(to: &file) { file in
            pixels.withUnsafeBytes { buffer -> Int32 in
                guard let basePointer = buffer.baseAddress else { return 0 }
                let stride = strideInBytes > 0 ? Int32(strideInBytes) : Int32(width * channels)
                switch format {
                case .png:
                    return cstb_write_png(append, file, Int32(width), Int32(height), Int32(channels), basePointer, stride)
                case .jpeg, .jpg:
                    let clampedQuality = Int32(max(1, min(100, quality)))
                    return cstb_write_jpeg(append, file, Int32(width), Int32(height), Int32(channels), basePointer, clampedQuality)
                case .bmp:
                    return cstb_write_bmp(append, file, Int32(width), Int32(height), Int32(channels), basePointer)
                case .tga:
                    return cstb_write_tga(append, file, Int32(width), Int32(height), Int32(channels), basePointer)
                case .raw:
                    return 1
                }
            }
        }

        guard success != 0 else {
            throw Error.encodingFailed
        }
        try file.write(to: URL(fileURLWithPath: path))
    }

    /// Encodes raw pixel byte data as a PNG image and writes it directly to disk.
    ///
    /// - Parameters:
    ///   - path: File system target path string.
    ///   - width: Image width in pixels.
    ///   - height: Image height in pixels.
    ///   - channels: Number of channels per pixel (e.g., 4 for RGBA, 3 for RGB, 1 for Grayscale).
    ///   - pixels: Raw pixel byte data.
    ///   - strideInBytes: Optional byte stride per row (0 defaults to `width * channels`).
    public static func savePNG(
        path: String,
        width: Int,
        height: Int,
        channels: Int,
        pixels: Data,
        strideInBytes: Int = 0
    ) throws {
        try save(
            path: path,
            width: width,
            height: height,
            channels: channels,
            pixels: pixels,
            format: .png,
            strideInBytes: strideInBytes
        )
    }
}
