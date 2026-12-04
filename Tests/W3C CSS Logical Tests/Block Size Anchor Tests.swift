import Testing
import W3C_CSS_Logical
import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.BlockSize {
    @Suite struct Anchoring {
        @Test func `block-size takes anchor-size(), as inline-size does`() {
            #expect(W3C.CSS.BlockSize.anchorSize("bar", .height).description == "anchor-size(--bar height)")
            #expect(W3C.CSS.InlineSize.anchorSize("bar", .width).description == "anchor-size(--bar width)")
        }
    }
}
