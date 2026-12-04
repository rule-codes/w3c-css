import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Number Tests` {
    @Test(arguments: [(0.0, "0"), (1.0, "1"), (1.5, "1.5"), (-2.25, "-2.25"), (100.0, "100")])
    func `a literal number is written without a trailing zero`(value: Double, expected: String) {
        #expect(W3C.CSS.Number(value).description == expected)
        #expect(W3C.CSS.Number(value) == .literal(value))
    }

    @Test func `a number is made from an integer and from literals`() {
        #expect(W3C.CSS.Number(3) == .literal(3))
        let whole: W3C.CSS.Number = 4
        let part: W3C.CSS.Number = 0.5
        #expect(whole == .literal(4))
        #expect(part == .literal(0.5))
        #expect(W3C.CSS.Number.zero == .literal(0))
        #expect(W3C.CSS.Number.one == .literal(1))
    }

    @Test func `literal numbers combine by arithmetic`() {
        #expect(W3C.CSS.Number(2) + W3C.CSS.Number(3) == .literal(5))
        #expect(W3C.CSS.Number(2) - W3C.CSS.Number(3) == .literal(-1))
        #expect(W3C.CSS.Number(2) * W3C.CSS.Number(3) == .literal(6))
        #expect(W3C.CSS.Number(3) / W3C.CSS.Number(2) == .literal(1.5))
        #expect(-W3C.CSS.Number(2) == .literal(-2))
    }

    @Test func `a calculation is a case of its own, with no literal beside it`() {
        let scale = W3C.CSS.Number.calc(.sum(.number(1), .number(2)))
        #expect(scale == .calculation(.sum(.number(1), .number(2))))
        #expect(scale.description == "calc(1 + 2)")
    }

    @Test func `a number with a calculation combines into one more node`() {
        let variable = W3C.CSS.Number.substitution(.init("scale"))
        #expect((variable * W3C.CSS.Number(2)).description == "calc(var(--scale) * 2)")
        #expect((W3C.CSS.Number(1) + variable).description == "calc(1 + var(--scale))")
    }
}
