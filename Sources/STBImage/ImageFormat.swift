import Foundation

/// General-purpose reusable media image file format enum across the engine.
public enum ImageFormat: String, Sendable, CaseIterable {
    case png
    case jpeg
    case jpg
    case bmp
    case tga
    case raw

    /// Standard file extension for this image format.
    public var fileExtension: String {
        switch self {
        case .png:
            return "png"
        case .jpeg, .jpg:
            return "jpg"
        case .bmp:
            return "bmp"
        case .tga:
            return "tga"
        case .raw:
            return "raw"
        }
    }
}
