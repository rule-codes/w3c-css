import Testing
import W3C_CSS
import W3C_CSS_Logical
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `BlockSize is written as CSS spells it`() {
        let values: [W3C.CSS.BlockSize] = [.auto, .minContent, .maxContent, .fitContent, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "min-content", "max-content", "fit-content", "inherit"])
    }

    @Test func `InlineSize is written as CSS spells it`() {
        let values: [W3C.CSS.InlineSize] = [.auto, .minContent, .maxContent, .fitContent, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "min-content", "max-content", "fit-content", "inherit"])
    }
}
