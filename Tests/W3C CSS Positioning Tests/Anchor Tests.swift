import Testing
import W3C_CSS_Positioning
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Anchor Tests` {
    @Test func `top is an edge of a named anchor`() {
        #expect(W3C.CSS.Top.anchor(.init("bar", .bottom)).description == "anchor(--bar bottom)")
        #expect(W3C.CSS.Top.anchor(.init(nil, .top, fallback: .px(8))).description == "anchor(top, 8px)")
    }

    @Test func `every inset property takes anchor()`() {
        #expect(W3C.CSS.Right.anchor("bar", .left).description == "anchor(--bar left)")
        #expect(W3C.CSS.Bottom.anchor("bar", .top).description == "anchor(--bar top)")
        #expect(W3C.CSS.Left.anchor("bar", .right).description == "anchor(--bar right)")
        #expect(W3C.CSS.InsetBlockStart.anchor("bar", .end).description == "anchor(--bar end)")
        #expect(W3C.CSS.InsetBlockEnd.anchor("bar", .start).description == "anchor(--bar start)")
        #expect(W3C.CSS.InsetInlineStart.anchor("bar", .selfEnd).description == "anchor(--bar self-end)")
        #expect(W3C.CSS.InsetInlineEnd.anchor("bar", .center).description == "anchor(--bar center)")
        #expect(W3C.CSS.Inset.Value.anchor(nil, .inside).description == "anchor(inside)")
    }

    @Test func `anchor() is a term of a calculation`() {
        #expect(W3C.CSS.Top.calc(.sum(.anchor(.init("bar", .bottom)), .px(6))).description == "calc(anchor(--bar bottom) + 6px)")
    }

    @Test func `an inset property takes anchor-size()`() {
        #expect(W3C.CSS.Top.anchorSize("bar", .width).description == "anchor-size(--bar width)")
        #expect(W3C.CSS.Bottom.anchorSize(fallback: .px(40)).description == "anchor-size(40px)")
        #expect(W3C.CSS.Top.anchorSize(nil, .height).description == "anchor-size(height)")
    }
}
