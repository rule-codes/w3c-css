import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

@Suite struct `Image Property CSS Text Tests` {
    @Test func `an image orientation is a keyword or an angle with an optional flip`() {
        #expect(W3C.CSS.ImageOrientation.none.description == "none")
        #expect(W3C.CSS.ImageOrientation.fromImage.description == "from-image")
        #expect(W3C.CSS.ImageOrientation.rotate90.description == "90deg")
        #expect(W3C.CSS.ImageOrientation.rotate180.description == "180deg")
        #expect(W3C.CSS.ImageOrientation.rotate270.description == "270deg")
        #expect(W3C.CSS.ImageOrientation.rotate90Flip.description == "90deg flip")
        #expect(W3C.CSS.ImageOrientation.flip.description == "0deg flip")
        #expect(W3C.CSS.ImageOrientation.global(.inherit).description == "inherit")
    }

    @Test func `an image resolution is from-image, a resolution or both, with an optional snap`() {
        let keyword: W3C.CSS.ImageResolution = .fromImage
        #expect(keyword.description == "from-image")
        #expect(keyword.snapped().description == "from-image snap")

        let resolution = W3C.CSS.ImageResolution.dpi(300)
        #expect(resolution.description == "300dpi")
        #expect(resolution.snapped().description == "300dpi snap")

        let fallback = W3C.CSS.ImageResolution(source: .fromImageWithFallback(.dppx(2)))
        #expect(fallback.description == "from-image 2dppx")
        #expect(fallback.snapped().description == "from-image 2dppx snap")

        #expect(W3C.CSS.ImageResolution(source: .fromImage).description == "from-image")
        #expect(W3C.CSS.ImageResolution(source: .resolution(.dpcm(118))).description == "118dpcm")
        #expect(W3C.CSS.ImageResolution.global(.unset).snapped().description == "unset")
    }

    @Test func `a paint order may name only the layer painted first`() {
        #expect(W3C.CSS.PaintOrder.first(.stroke).description == "stroke")
        #expect(W3C.CSS.PaintOrder.first(.markers).description == "markers")
    }
}
