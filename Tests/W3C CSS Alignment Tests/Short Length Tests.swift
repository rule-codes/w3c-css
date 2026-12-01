import Testing
import W3C_CSS_Alignment
import W3C_CSS_Values

@Suite
struct `Short Length Tests` {
    @Test
    func `vertical-align takes a length or a percentage as it is written`() {
        #expect(VerticalAlign.em(-0.2).description == "-0.2em")
        #expect(VerticalAlign.px(2) == .lengthPercentage(.px(2)))
        #expect(VerticalAlign.percent(50).description == "50%")
        #expect(VerticalAlign.ch(46).description == "46ch")
        #expect(VerticalAlign.dvh(100).description == "100dvh")
        #expect(VerticalAlign.in(1).description == "1in")
    }
}
