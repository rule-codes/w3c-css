import Testing
import W3C_CSS
import W3C_CSS_Fonts
import W3C_CSS_Variables

@Suite struct `Font Variable CSS Text Tests` {
    @Test func `a family from a variable`() {
        let body = W3C.CSS.Variable<W3C.CSS.FontFamily>("body")
        #expect(W3C.CSS.FontFamily.Family.variable(body).description == "var(--body)")
    }

    @Test func `a feature value written as an integer literal`() {
        let value: W3C.CSS.FeatureValue = 3
        #expect(value.description == "3")
        #expect(W3C.CSS.FontFeatureSettings("salt", value).declaration.description == #"font-feature-settings:"salt" 3"#)
    }
}
