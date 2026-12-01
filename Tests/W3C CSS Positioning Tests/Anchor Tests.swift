import Testing
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Positioning

@Suite struct `Anchor Tests` {
    @Test func `top is an edge of a named anchor`() {
        #expect(Top.anchor(.init("bar", .bottom)).description == "anchor(--bar bottom)")
        #expect(Top.anchor(.init(nil, .top, fallback: .px(8))).description == "anchor(top, 8px)")
    }

    @Test func `every inset property takes anchor()`() {
        #expect(Right.anchor("bar", .left).description == "anchor(--bar left)")
        #expect(Bottom.anchor("bar", .top).description == "anchor(--bar top)")
        #expect(Left.anchor("bar", .right).description == "anchor(--bar right)")
        #expect(InsetBlockStart.anchor("bar", .end).description == "anchor(--bar end)")
        #expect(InsetBlockEnd.anchor("bar", .start).description == "anchor(--bar start)")
        #expect(InsetInlineStart.anchor("bar", .selfEnd).description == "anchor(--bar self-end)")
        #expect(InsetInlineEnd.anchor("bar", .center).description == "anchor(--bar center)")
        #expect(Inset.Value.anchor(nil, .inside).description == "anchor(inside)")
    }

    @Test func `anchor() is a term of a calculation`() {
        #expect(Top.calc(.sum(.anchor(.init("bar", .bottom)), .px(6))).description == "calc(anchor(--bar bottom) + 6px)")
    }

    @Test func `an inset property takes anchor-size()`() {
        #expect(Top.anchorSize("bar", .width).description == "anchor-size(--bar width)")
        #expect(Bottom.anchorSize(fallback: .px(40)).description == "anchor-size(40px)")
        #expect(Top.anchorSize(nil, .height).description == "anchor-size(height)")
    }
}
