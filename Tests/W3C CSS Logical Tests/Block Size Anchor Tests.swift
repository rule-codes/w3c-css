import Testing
import W3C_CSS_Logical
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Block Size Anchor Tests` {
    @Test func `block-size takes anchor-size(), as inline-size does`() {
        #expect(BlockSize.anchorSize("bar", .height).description == "anchor-size(--bar height)")
        #expect(InlineSize.anchorSize("bar", .width).description == "anchor-size(--bar width)")
    }
}
