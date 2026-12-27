import Testing
import W3C
import W3C_CSS
import W3C_CSS_Flexbox
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `BoxOrient is written as CSS spells it`() {
        let values: [W3C.CSS.BoxOrient] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
