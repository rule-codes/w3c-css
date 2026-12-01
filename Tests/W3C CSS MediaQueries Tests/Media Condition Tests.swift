import Testing
import W3C_CSS_Values

@testable import W3C_CSS_MediaQueries

@Suite struct `Media Condition Tests` {
    @Test func `negating a list negates every query`() {
        let either = Media.minWidth(.px(800)) || Media.orientation(.landscape)
        #expect((!either).prelude == "(not (min-width: 800px)) and (not (orientation: landscape))")
    }

    @Test func `joining lists joins every pair of queries`() {
        let either = Media.screen || Media.print
        #expect((either && Media.minWidth(.px(1))).prelude == "screen and (min-width: 1px), print and (min-width: 1px)")
    }

    @Test func `a condition after a media type keeps or in parentheses`() {
        let query = Media([.type(.screen, nil, .or([.feature("hover", "hover"), .feature("pointer", "fine")]))])
        #expect(query.prelude == "screen and ((hover: hover) or (pointer: fine))")
    }

    @Test func `all before a condition is left out`() {
        #expect((Media.all && Media.hover).prelude == "(hover: hover)")
    }

    @Test func `a negated condition joined with another is in parentheses`() {
        let query = !Media.hover && Media.minWidth(.px(1))
        #expect(query.prelude == "(not (hover: hover)) and (min-width: 1px)")
    }
}
