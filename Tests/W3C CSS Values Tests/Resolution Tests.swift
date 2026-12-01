import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Resolution Tests` {
    @Test func `a resolution is written in its own unit`() {
        #expect(Resolution.dpi(96).description == "96dpi")
        #expect(Resolution.dpcm(37.8).description == "37.8dpcm")
        #expect(Resolution.dppx(2).description == "2dppx")
        #expect(Resolution.x(1.5).description == "1.5x")
    }

    @Test func `the named resolutions are in dots per inch`() {
        #expect(Resolution.standard == .dpi(96))
        #expect(Resolution.retina == .dpi(192))
        #expect(Resolution.print == .dpi(300))
    }

    @Test func `a resolution takes a calculation or a variable`() {
        #expect(Resolution.substitution(.init("density")).description == "var(--density)")
        #expect(Resolution.calc(.maximum([.resolution(.dppx(1)), .resolution(.dppx(2))])).description == "max(1dppx, 2dppx)")
    }
}
