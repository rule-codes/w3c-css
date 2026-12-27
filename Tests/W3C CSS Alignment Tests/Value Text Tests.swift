import Testing
import W3C
import W3C_CSS
import W3C_CSS_Alignment
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `VerticalAlign is written as CSS spells it`() {
        let values: [W3C.CSS.VerticalAlign] = [.baseline, .sub, .super, .textTop, .textBottom, .middle, .top, .bottom, .global(.inherit)]
        #expect(values.map(\.description) == ["baseline", "sub", "super", "text-top", "text-bottom", "middle", "top", "bottom", "inherit"])
    }
}
