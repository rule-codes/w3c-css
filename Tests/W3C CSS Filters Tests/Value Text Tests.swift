import Testing
import W3C
import W3C_CSS
import W3C_CSS_Filters
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `BackdropFilter is written as CSS spells it`() {
        let values: [W3C.CSS.BackdropFilter] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
