import Testing
import W3C_CSS_Shared
import W3C_CSS_UI

@Suite struct `MozImageRegion Tests` {
    @Test func `the vendor property is declared with its leading dash`() {
        #expect(W3C.CSS.MozImageRegion.auto.declaration.description.hasPrefix("-moz-image-region:"))
    }
}
