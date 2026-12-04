import Testing
import W3C_CSS_Images
import W3C_CSS_Masking
import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.Mask {
    @Suite struct Serialization {
        static let gradient = W3C.CSS.Gradient.linearGradient(to: .right, colors: [.named(.red), .named(.blue)])

        @Test func `a url is wrapped once`() {
            #expect(W3C.CSS.MaskBorderSource.url("m.svg").description == #"url("m.svg")"#)
            #expect(W3C.CSS.Mask.url("m.svg").description.hasPrefix(#"url("m.svg")"#))
        }

        @Test func `a gradient source is written as the gradient, not a string`() {
            #expect(W3C.CSS.MaskBorderSource.gradient(Self.gradient).description == "linear-gradient(to right, red, blue)")
            #expect(W3C.CSS.Mask.gradient(Self.gradient).description.hasPrefix("linear-gradient(to right, red, blue)"))
        }

        @Test func `a clip path writes its path string once and custom text as is`() {
            #expect(W3C.CSS.ClipPath.path("M0 0").description == #"path("M0 0")"#)
            #expect(W3C.CSS.ClipPath.custom("border-box").description == "border-box")
        }
    }
}
