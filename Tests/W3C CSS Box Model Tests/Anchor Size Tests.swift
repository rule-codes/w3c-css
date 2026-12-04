import Testing
import W3C_CSS_Box_Model
import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.Width {
    @Suite struct Anchoring {
        @Test func `a sizing or margin property takes anchor-size()`() {
            #expect(W3C.CSS.Width.anchorSize("bar", .width).description == "anchor-size(--bar width)")
            #expect(W3C.CSS.MaxHeight.anchorSize(fallback: .px(40)).description == "anchor-size(40px)")
            #expect(W3C.CSS.MarginTop.anchorSize(nil, .height).description == "anchor-size(height)")
        }
    }
}
