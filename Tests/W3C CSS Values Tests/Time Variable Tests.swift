import Testing
import W3C_CSS_Shared
import W3C_CSS_Variables

@testable import W3C_CSS_Values

extension W3C.CSS.Time {
    @Suite
    struct Variables {
        @Test
        func `a time read from a custom property`() {
            let pace = W3C.CSS.Variable<W3C.CSS.Time>("pace")
            #expect(W3C.CSS.Time.variable(pace).description == "var(--pace)")
            #expect(W3C.CSS.Time.variable(pace) != W3C.CSS.Time.variable("other"))
            #expect(W3C.CSS.Time.variable(pace) != W3C.CSS.Time.zero)
            #expect(W3C.CSS.Time.s(0.2).description == "0.2s")
        }

        @Test
        func `a ratio of whole numbers`() {
            #expect(W3C.CSS.Ratio(width: 16, height: 10).description == "16 / 10")
        }
    }
}
