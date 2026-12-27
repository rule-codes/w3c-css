import Testing
import W3C
import W3C_CSS
import W3C_CSS_Box_Model
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `BoxSizing is written as CSS spells it`() {
        let values: [W3C.CSS.BoxSizing] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Height is written as CSS spells it`() {
        let values: [W3C.CSS.Height] = [.lengthPercentage(.px(4)), .auto, .maxContent, .minContent, .fitContent, .global(.inherit)]
        #expect(values.map(\.description) == ["4px", "auto", "max-content", "min-content", "fit-content", "inherit"])
    }

    @Test func `Margin is written as CSS spells it`() {
        let values: [W3C.CSS.Margin] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MarginBlock is written as CSS spells it`() {
        let values: [W3C.CSS.MarginBlock] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MarginBlockEnd is written as CSS spells it`() {
        let values: [W3C.CSS.MarginBlockEnd] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginBlockStart is written as CSS spells it`() {
        let values: [W3C.CSS.MarginBlockStart] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginBottom is written as CSS spells it`() {
        let values: [W3C.CSS.MarginBottom] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MarginInline is written as CSS spells it`() {
        let values: [W3C.CSS.MarginInline] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MarginInlineEnd is written as CSS spells it`() {
        let values: [W3C.CSS.MarginInlineEnd] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginInlineStart is written as CSS spells it`() {
        let values: [W3C.CSS.MarginInlineStart] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginLeft is written as CSS spells it`() {
        let values: [W3C.CSS.MarginLeft] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginRight is written as CSS spells it`() {
        let values: [W3C.CSS.MarginRight] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginTop is written as CSS spells it`() {
        let values: [W3C.CSS.MarginTop] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `MarginTrim is written as CSS spells it`() {
        let values: [W3C.CSS.MarginTrim] = [.block, .blockEnd, .inline, .inlineStart, .inlineEnd, .global(.inherit)]
        #expect(values.map(\.description) == ["block", "block-end", "inline", "inline-start", "inline-end", "inherit"])
    }

    @Test func `MaxHeight is written as CSS spells it`() {
        let values: [W3C.CSS.MaxHeight] = [.maxContent, .minContent, .stretch, .global(.inherit)]
        #expect(values.map(\.description) == ["max-content", "min-content", "stretch", "inherit"])
    }

    @Test func `MaxWidth is written as CSS spells it`() {
        let values: [W3C.CSS.MaxWidth] = [.none, .maxContent, .minContent, .stretch, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "max-content", "min-content", "stretch", "inherit"])
    }

    @Test func `MinHeight is written as CSS spells it`() {
        let values: [W3C.CSS.MinHeight] = [.auto, .none, .maxContent, .minContent, .stretch, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "max-content", "min-content", "stretch", "inherit"])
    }

    @Test func `MinWidth is written as CSS spells it`() {
        let values: [W3C.CSS.MinWidth] = [.auto, .none, .maxContent, .minContent, .stretch, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "max-content", "min-content", "stretch", "inherit"])
    }

    @Test func `Overflow is written as CSS spells it`() {
        let values: [W3C.CSS.Overflow] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OverflowAnchor is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowAnchor] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `OverflowBlock is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowBlock] = [.hidden, .clip, .scroll, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["hidden", "clip", "scroll", "auto", "inherit"])
    }

    @Test func `OverflowClipMargin is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowClipMargin] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OverflowInline is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowInline] = [.visible, .clip, .scroll, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["visible", "clip", "scroll", "auto", "inherit"])
    }

    @Test func `OverflowWrap is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowWrap] = [.normal, .anywhere, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "anywhere", "inherit"])
    }

    @Test func `OverflowX is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowX] = [.visible, .hidden, .scroll, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["visible", "hidden", "scroll", "auto", "inherit"])
    }

    @Test func `OverflowY is written as CSS spells it`() {
        let values: [W3C.CSS.OverflowY] = [.visible, .hidden, .clip, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["visible", "hidden", "clip", "auto", "inherit"])
    }

    @Test func `Padding is written as CSS spells it`() {
        let values: [W3C.CSS.Padding] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingBlock is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingBlock] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingBlockEnd is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingBlockEnd] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingBlockStart is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingBlockStart] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingBottom is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingBottom] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingInline is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingInline] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingInlineEnd is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingInlineEnd] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingInlineStart is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingInlineStart] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingLeft is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingLeft] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingRight is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingRight] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PaddingTop is written as CSS spells it`() {
        let values: [W3C.CSS.PaddingTop] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Width is written as CSS spells it`() {
        let values: [W3C.CSS.Width] = [.maxContent, .minContent, .fitContent, .stretch, .global(.inherit)]
        #expect(values.map(\.description) == ["max-content", "min-content", "fit-content", "stretch", "inherit"])
    }
}
