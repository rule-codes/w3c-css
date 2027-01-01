import Standard_Library_Extensions_Test_Support
import Testing
import W3C_CSS
import W3C_CSS_Containment
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Container Tests` {
    @Test func `a range names the feature between its bounds`() {
        #expect(W3C.CSS.Container.width(.range(min: .px(400), max: .px(800))).prelude == "(400px <= width <= 800px)")
    }

    @Test(.hang) func `joined and negated queries are in parentheses`() {
        let wide = W3C.CSS.Container.width(name: "card", .greaterThan(.px(400)))
        #expect(wide.and(.orientation(.landscape)).prelude == "card (width > 400px) and (orientation: landscape)")
        let either = W3C.CSS.Container.Condition.or([.width(.lessThan(.px(10))), .height(.lessThan(.px(10)))])
        #expect(W3C.CSS.Container.not(either).prelude == "not ((width < 10px) or (height < 10px))")
        #expect(wide.or(.not(.aspectRatio(.greaterThan(16, 9)))).prelude == "card (width > 400px) or (not (aspect-ratio > 16 / 9))")
    }
}
