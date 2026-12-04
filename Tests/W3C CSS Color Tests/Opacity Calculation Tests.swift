import Testing
import W3C_CSS_Color
import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.Opacity {
    @Suite struct Calculating {
        @Test func `opacity takes a variable with a fallback and a calculation`() {
            #expect(W3C.CSS.Opacity.calc(.substitution(.init("wash", fallback: "1"))).description == "var(--wash, 1)")
            #expect(W3C.CSS.Opacity.calc(.product(.number(0.6), .substitution(.init("wash", fallback: "1")))).description == "calc(0.6 * var(--wash, 1))")
        }
    }
}
