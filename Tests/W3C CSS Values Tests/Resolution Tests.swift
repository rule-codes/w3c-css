import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Resolution Tests` {
    @Test func `a resolution is written in its own unit`() {
        #expect(W3C.CSS.Resolution.dpi(96).description == "96dpi")
        #expect(W3C.CSS.Resolution.dpcm(37.8).description == "37.8dpcm")
        #expect(W3C.CSS.Resolution.dppx(2).description == "2dppx")
        #expect(W3C.CSS.Resolution.x(1.5).description == "1.5x")
    }

    @Test func `the named resolutions are in dots per inch`() {
        #expect(W3C.CSS.Resolution.standard == .dpi(96))
        #expect(W3C.CSS.Resolution.retina == .dpi(192))
        #expect(W3C.CSS.Resolution.print == .dpi(300))
    }

    @Test func `a resolution takes a calculation or a variable`() {
        #expect(W3C.CSS.Resolution.substitution(.init("density")).description == "var(--density)")
        #expect(W3C.CSS.Resolution.calc(.maximum([.resolution(.dppx(1)), .resolution(.dppx(2))])).description == "max(1dppx, 2dppx)")
    }
}
