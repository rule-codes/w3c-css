import Testing
import W3C
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `BackgroundPosition is written as CSS spells it`() {
        let values: [W3C.CSS.BackgroundPosition] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Border is written as CSS spells it`() {
        let values: [W3C.CSS.Border] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlock is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlock] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockEnd is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockEnd] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockEndColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockEndColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockEndStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockEndStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockEndWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockEndWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockStart is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockStart] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockStartColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockStartColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockStartStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockStartStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockStartWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockStartWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBlockWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBlockWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBottom is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBottom] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBottomColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBottomColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBottomLeftRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBottomLeftRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBottomRightRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBottomRightRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBottomStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBottomStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderBottomWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderBottomWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderEndEndRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderEndEndRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderEndStartRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderEndStartRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderImageSource is written as CSS spells it`() {
        let values: [W3C.CSS.BorderImageSource] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `BorderInline is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInline] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineEnd is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineEnd] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineEndColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineEndColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineEndStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineEndStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineEndWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineEndWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineStart is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineStart] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineStartColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineStartColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineStartStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineStartStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineStartWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineStartWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderInlineWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderInlineWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderLeft is written as CSS spells it`() {
        let values: [W3C.CSS.BorderLeft] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderLeftColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderLeftColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderLeftStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderLeftStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderLeftWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderLeftWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderRight is written as CSS spells it`() {
        let values: [W3C.CSS.BorderRight] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderRightColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderRightColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderRightStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderRightStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderRightWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderRightWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderStartEndRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderStartEndRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderStartStartRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderStartStartRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderTop is written as CSS spells it`() {
        let values: [W3C.CSS.BorderTop] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderTopColor is written as CSS spells it`() {
        let values: [W3C.CSS.BorderTopColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderTopLeftRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderTopLeftRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderTopRightRadius is written as CSS spells it`() {
        let values: [W3C.CSS.BorderTopRightRadius] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderTopStyle is written as CSS spells it`() {
        let values: [W3C.CSS.BorderTopStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderTopWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderTopWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `BorderWidth is written as CSS spells it`() {
        let values: [W3C.CSS.BorderWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
