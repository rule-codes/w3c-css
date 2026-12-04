import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Percentage Tests` {
    @Test(arguments: [(0.0, "0%"), (50.0, "50%"), (33.5, "33.5%"), (-10.0, "-10%"), (150.0, "150%")])
    func `a literal percentage is written with its sign`(value: Double, expected: String) {
        #expect(W3C.CSS.Percentage(value).description == expected)
        #expect(W3C.CSS.Percentage(value) == .literal(value))
    }

    @Test func `a percentage is made from an integer, from literals and from a number`() {
        let whole: W3C.CSS.Percentage = 25
        let part: W3C.CSS.Percentage = 12.5
        #expect(whole == .literal(25))
        #expect(part == .literal(12.5))
        #expect(40.percent == .literal(40))
        #expect(2.5.percentage == .literal(2.5))
        #expect(W3C.CSS.Percentage.zero == .literal(0))
        #expect(W3C.CSS.Percentage.half == .literal(50))
        #expect(W3C.CSS.Percentage.full == .literal(100))
    }

    @Test func `literal percentages combine by arithmetic`() {
        #expect(W3C.CSS.Percentage(20) + W3C.CSS.Percentage(30) == .literal(50))
        #expect(W3C.CSS.Percentage(20) - W3C.CSS.Percentage(30) == .literal(-10))
        #expect(W3C.CSS.Percentage(20) * 2 == .literal(40))
        #expect(W3C.CSS.Percentage(20) / 4 == .literal(5))
    }

    @Test func `a percentage with a calculation combines into one more node`() {
        let variable = W3C.CSS.Percentage.substitution(.init("share"))
        #expect(variable.description == "var(--share)")
        #expect((variable + W3C.CSS.Percentage(10)).description == "calc(var(--share) + 10%)")
        #expect((variable * 2).description == "calc(var(--share) * 2)")
    }
}
