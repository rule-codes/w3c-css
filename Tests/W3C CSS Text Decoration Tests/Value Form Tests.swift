import Testing
import W3C_CSS
import W3C_CSS_Text_Decoration
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `several lines share a style`() {
        #expect(W3C.CSS.TextDecoration.lines([.value(.underline), .value(.overline)], style: .dotted, color: .named(.red), thickness: .px(2)).description == "dotted underline overline red 2px")
    }
}
