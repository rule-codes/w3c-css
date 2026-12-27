import Testing
import W3C
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Masking
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `Mask is written as CSS spells it`() {
        let values: [W3C.CSS.Mask] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `Mask.Reference is written as CSS spells it`() {
        let values: [W3C.CSS.Mask.Reference] = [.none]
        #expect(values.map(\.description) == ["none"])
    }
}
