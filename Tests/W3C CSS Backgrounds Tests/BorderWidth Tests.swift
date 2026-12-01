import Testing
import W3C_CSS_Backgrounds
import W3C_CSS_Shared

@Suite struct `BorderWidth Tests` {
    @Test func `a vertical and a horizontal width are both written`() {
        #expect(BorderWidth(vertical: .thin, horizontal: .thick).description == "thin thick")
    }
}
