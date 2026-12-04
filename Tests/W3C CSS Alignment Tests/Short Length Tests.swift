import Testing
import W3C
import W3C_CSS_Alignment
import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.VerticalAlign {
    @Suite
    struct Shorthand {
        @Test
        func `vertical-align takes a length or a percentage as it is written`() {
            #expect(W3C.CSS.VerticalAlign.em(-0.2).description == "-0.2em")
            #expect(W3C.CSS.VerticalAlign.px(2) == .lengthPercentage(.px(2)))
            #expect(W3C.CSS.VerticalAlign.percent(50).description == "50%")
            #expect(W3C.CSS.VerticalAlign.ch(46).description == "46ch")
            #expect(W3C.CSS.VerticalAlign.dvh(100).description == "100dvh")
            #expect(W3C.CSS.VerticalAlign.in(1).description == "1in")
        }
    }
}
