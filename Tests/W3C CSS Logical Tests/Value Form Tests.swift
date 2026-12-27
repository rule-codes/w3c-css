import Testing
import W3C_CSS
import W3C_CSS_Logical
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `fit-content with a limit is a function`() {
        #expect(W3C.CSS.InlineSize.fitContentLength(.px(4)).description == "fit-content(4px)")
    }
}
