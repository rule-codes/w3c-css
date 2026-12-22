import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Border side width Tests` {
    @Test func `border-bottom-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderBottomWidth.property == "border-bottom-width")
        #expect([W3C.CSS.BorderBottomWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-left-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderLeftWidth.property == "border-left-width")
        #expect([W3C.CSS.BorderLeftWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-right-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderRightWidth.property == "border-right-width")
        #expect([W3C.CSS.BorderRightWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-top-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderTopWidth.property == "border-top-width")
        #expect([W3C.CSS.BorderTopWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-block-start-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderBlockStartWidth.property == "border-block-start-width")
        #expect([W3C.CSS.BorderBlockStartWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-block-end-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderBlockEndWidth.property == "border-block-end-width")
        #expect([W3C.CSS.BorderBlockEndWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-inline-start-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderInlineStartWidth.property == "border-inline-start-width")
        #expect([W3C.CSS.BorderInlineStartWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-inline-end-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderInlineEndWidth.property == "border-inline-end-width")
        #expect([W3C.CSS.BorderInlineEndWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-inline-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderInlineWidth.property == "border-inline-width")
        #expect([W3C.CSS.BorderInlineWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }

    @Test func `border-block-width is a line width keyword or a length, medium at first`() {
        #expect(W3C.CSS.BorderBlockWidth.property == "border-block-width")
        #expect([W3C.CSS.BorderBlockWidth.thin, .medium, .thick, .default, .length(.px(2))].map(\.description) == ["thin", "medium", "thick", "medium", "2px"])
    }
}
