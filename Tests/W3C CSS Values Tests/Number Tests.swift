import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Number Tests` {
    @Test(arguments: [(0.0, "0"), (1.0, "1"), (1.5, "1.5"), (-2.25, "-2.25"), (100.0, "100")])
    func `a literal number is written without a trailing zero`(value: Double, expected: String) {
        #expect(Number(value).description == expected)
        #expect(Number(value) == .literal(value))
    }

    @Test func `a number is made from an integer and from literals`() {
        #expect(Number(3) == .literal(3))
        let whole: Number = 4
        let part: Number = 0.5
        #expect(whole == .literal(4))
        #expect(part == .literal(0.5))
        #expect(Number.zero == .literal(0))
        #expect(Number.one == .literal(1))
    }

    @Test func `literal numbers combine by arithmetic`() {
        #expect(Number(2) + Number(3) == .literal(5))
        #expect(Number(2) - Number(3) == .literal(-1))
        #expect(Number(2) * Number(3) == .literal(6))
        #expect(Number(3) / Number(2) == .literal(1.5))
        #expect(-Number(2) == .literal(-2))
    }

    @Test func `a calculation is a case of its own, with no literal beside it`() {
        let scale = Number.calc(.sum(.number(1), .number(2)))
        #expect(scale == .calculation(.sum(.number(1), .number(2))))
        #expect(scale.description == "calc(1 + 2)")
    }

    @Test func `a number with a calculation combines into one more node`() {
        let variable = Number.substitution(.init("scale"))
        #expect((variable * Number(2)).description == "calc(var(--scale) * 2)")
        #expect((Number(1) + variable).description == "calc(1 + var(--scale))")
    }
}
