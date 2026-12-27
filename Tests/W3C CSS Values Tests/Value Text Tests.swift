import Testing
import W3C
import W3C_CSS
import W3C_CSSOM
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `Anchor.Side is written as CSS spells it`() {
        let values: [W3C.CSS.Anchor.Side] = [.outside, .selfStart, .percentage(50)]
        #expect(values.map(\.description) == ["outside", "self-start", "50%"])
    }

    @Test func `Size is written as CSS spells it`() {
        let values: [W3C.CSS.Size] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
