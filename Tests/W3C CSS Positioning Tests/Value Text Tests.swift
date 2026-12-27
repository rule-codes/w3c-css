import Testing
import W3C
import W3C_CSS
import W3C_CSS_Positioning
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `Bottom is written as CSS spells it`() {
        let values: [W3C.CSS.Bottom] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `InsetBlockEnd is written as CSS spells it`() {
        let values: [W3C.CSS.InsetBlockEnd] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `InsetBlockStart is written as CSS spells it`() {
        let values: [W3C.CSS.InsetBlockStart] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `InsetInlineEnd is written as CSS spells it`() {
        let values: [W3C.CSS.InsetInlineEnd] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `InsetInlineStart is written as CSS spells it`() {
        let values: [W3C.CSS.InsetInlineStart] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `Left is written as CSS spells it`() {
        let values: [W3C.CSS.Left] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `PositionArea is written as CSS spells it`() {
        let values: [W3C.CSS.PositionArea] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PositionTryFallbacks is written as CSS spells it`() {
        let values: [W3C.CSS.PositionTryFallbacks] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `Right is written as CSS spells it`() {
        let values: [W3C.CSS.Right] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `Top is written as CSS spells it`() {
        let values: [W3C.CSS.Top] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }
}
