import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Percentage Tests` {
    @Test(arguments: [(0.0, "0%"), (50.0, "50%"), (33.5, "33.5%"), (-10.0, "-10%"), (150.0, "150%")])
    func `a literal percentage is written with its sign`(value: Double, expected: String) {
        #expect(Percentage(value).description == expected)
        #expect(Percentage(value) == .literal(value))
    }

    @Test func `a percentage is made from an integer, from literals and from a number`() {
        let whole: Percentage = 25
        let part: Percentage = 12.5
        #expect(whole == .literal(25))
        #expect(part == .literal(12.5))
        #expect(40.percent == .literal(40))
        #expect(2.5.percentage == .literal(2.5))
        #expect(Percentage.zero == .literal(0))
        #expect(Percentage.half == .literal(50))
        #expect(Percentage.full == .literal(100))
    }

    @Test func `literal percentages combine by arithmetic`() {
        #expect(Percentage(20) + Percentage(30) == .literal(50))
        #expect(Percentage(20) - Percentage(30) == .literal(-10))
        #expect(Percentage(20) * 2 == .literal(40))
        #expect(Percentage(20) / 4 == .literal(5))
    }

    @Test func `a percentage with a calculation combines into one more node`() {
        let variable = Percentage.substitution(.init("share"))
        #expect(variable.description == "var(--share)")
        #expect((variable + Percentage(10)).description == "calc(var(--share) + 10%)")
        #expect((variable * 2).description == "calc(var(--share) * 2)")
    }
}
