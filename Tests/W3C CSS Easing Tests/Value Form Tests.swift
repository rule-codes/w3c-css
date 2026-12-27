import Testing
import W3C
import W3C_CSS
import W3C_CSS_Easing
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `a substitution is an easing function`() {
        #expect(W3C.CSS.EasingFunction.substitution(.init("ease")).description == "var(--ease)")
    }
}
