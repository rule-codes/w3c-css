import Testing
import W3C
import W3C_CSS
import W3C_CSS_Pseudo_Elements
import W3C_CSS_Selectors

@Suite struct `Value Form Tests` {
    @Test func `a function without an argument is its name`() {
        #expect(W3C.CSS.Part().description == "::part")
        #expect(W3C.CSS.Slotted().description == "::slotted")
    }
}
