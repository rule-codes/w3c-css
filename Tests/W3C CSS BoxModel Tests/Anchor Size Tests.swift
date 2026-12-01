import Testing
import W3C_CSS_BoxModel
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Anchor Size Tests` {
    @Test func `a sizing or margin property takes anchor-size()`() {
        #expect(Width.anchorSize("bar", .width).description == "anchor-size(--bar width)")
        #expect(MaxHeight.anchorSize(fallback: .px(40)).description == "anchor-size(40px)")
        #expect(MarginTop.anchorSize(nil, .height).description == "anchor-size(height)")
    }
}
