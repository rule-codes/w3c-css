import Testing
import W3C_CSS_Backgrounds
import W3C_CSS_Shared
import W3C_CSS_Variables

@Suite struct `BoxShadow Tests` {
    @Test func `a box shadow is declared as box-shadow, also from a variable`() {
        #expect(W3C.CSS.BoxShadow.none.declaration.description == "box-shadow:none")
        #expect(W3C.CSS.BoxShadow.variable("pop").declaration.description == "box-shadow:var(--pop)")
    }
}
