import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Syntax
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `the other forms of a color property`() {
        #expect(W3C.CSS.Appearance.compat(.button).description == "button")
        #expect(W3C.CSS.FloodOpacity.number(.calc(.sum(.number(1), .number(2)))).description == "calc(1 + 2)")
    }
}
