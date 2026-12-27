import Testing
import W3C
import W3C_CSS
import W3C_CSS_Selectors

@Suite struct `Value Text Tests` {
    @Test func `Selector.Combinator is written as CSS spells it`() {
        let values: [W3C.CSS.Selector.Combinator] = [.descendant]
        #expect(values.map(\.description) == [" "])
    }
}
