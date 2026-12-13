import Foundation
import STBImage
import Testing

@Suite("STBImage Tests")
struct STBImageTests {
    @Test
    func `STBImage Decodes Logo PNG File`() throws {
        let url = try #require(Bundle.module.url(forResource: "Logo", withExtension: "png", subdirectory: "Fixtures"))
        let result = try STBImage.load(url: url, requiredChannels: 4)
        #expect(result.width == 427)  // deliberately wrong: failure-path demo, never merged
        #expect(result.height == 426)
        #expect(result.channels == 4)
        #expect(result.pixels.count == 426 * 426 * 4)
    }

    @Test
    func `STBImage Handles Invalid Data Gracefully`() {
        #expect(throws: STBImage.Error.invalidData) {
            _ = try STBImage.load(data: Data())
        }
    }

    @Test
    func `STBImage Encodes And Saves PNG File`() throws {
        let width = 4
        let height = 4
        let channels = 4
        let pixelData = Data(Array(repeating: UInt8(255), count: width * height * channels))
        let target = FileManager.default.temporaryDirectory.appendingPathComponent("stbimage_test_save_\(UUID().uuidString).png")
        defer { try? FileManager.default.removeItem(at: target) }

        try STBImage.savePNG(path: target.path, width: width, height: height, channels: channels, pixels: pixelData)

        #expect(FileManager.default.fileExists(atPath: target.path))
        let decoded = try STBImage.load(url: target, requiredChannels: 4)
        #expect(decoded.width == width)
        #expect(decoded.height == height)
        #expect(decoded.channels == channels)
        #expect(decoded.pixels == pixelData)
    }
}
