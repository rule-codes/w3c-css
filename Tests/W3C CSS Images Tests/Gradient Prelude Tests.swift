import Testing
import W3C
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Images

extension W3C.CSS.Gradient {
    @Suite struct Prelude {
        @Test func `shape and interpolation are one part before the first comma`() {
            let conic = W3C.CSS.Gradient.conic(
                angle: .deg(45),
                at: .center,
                colorStops: [W3C.CSS.Gradient.ColorStop(.named(.red)), W3C.CSS.Gradient.ColorStop(.named(.blue))],
                interpolation: .rectangular(.lab)
            )
            #expect(conic.description == "conic-gradient(from 45deg at center in lab, red, blue)")
            let radial = W3C.CSS.Gradient.radial(
                options: .init(shape: .circle),
                colorStops: [W3C.CSS.Gradient.ColorStop(.named(.red)), W3C.CSS.Gradient.ColorStop(.named(.blue))],
                interpolation: .polar(.hsl, .shorter)
            )
            #expect(radial.description == "radial-gradient(circle in hsl shorter hue, red, blue)")
        }
    }
}
