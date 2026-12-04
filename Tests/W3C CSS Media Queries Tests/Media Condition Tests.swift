import Testing
import W3C
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Media_Queries

extension W3C.CSS.Media {
    @Suite struct Conditions {
        @Test func `negating a list negates every query`() {
            let either = W3C.CSS.Media.minWidth(.px(800)) || W3C.CSS.Media.orientation(.landscape)
            #expect((!either).prelude == "(not (min-width: 800px)) and (not (orientation: landscape))")
        }

        @Test func `joining lists joins every pair of queries`() {
            let either = W3C.CSS.Media.screen || W3C.CSS.Media.print
            #expect((either && W3C.CSS.Media.minWidth(.px(1))).prelude == "screen and (min-width: 1px), print and (min-width: 1px)")
        }

        @Test func `a condition after a media type keeps or in parentheses`() {
            let query = W3C.CSS.Media([.type(.screen, nil, .or([.feature("hover", "hover"), .feature("pointer", "fine")]))])
            #expect(query.prelude == "screen and ((hover: hover) or (pointer: fine))")
        }

        @Test func `all before a condition is left out`() {
            #expect((W3C.CSS.Media.all && W3C.CSS.Media.hover).prelude == "(hover: hover)")
        }

        @Test func `a negated condition joined with another is in parentheses`() {
            let query = !W3C.CSS.Media.hover && W3C.CSS.Media.minWidth(.px(1))
            #expect(query.prelude == "(not (hover: hover)) and (min-width: 1px)")
        }
    }
}
