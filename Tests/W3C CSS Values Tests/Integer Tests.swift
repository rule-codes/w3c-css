import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Integer Tests` {
    @Test(arguments: [(0, "0"), (7, "7"), (-3, "-3")])
    func `a literal integer is written as it is`(value: Int, expected: String) {
        #expect(W3C.CSS.Integer(value).description == expected)
        #expect(W3C.CSS.Integer(value) == .literal(value))
    }

    @Test func `literal integers combine by arithmetic`() {
        let two: W3C.CSS.Integer = 2
        #expect(two + 3 == .literal(5))
        #expect(two - 3 == .literal(-1))
        #expect(-two == .literal(-2))
        #expect(W3C.CSS.Integer.zero == .literal(0))
        #expect(W3C.CSS.Integer.one == .literal(1))
    }

    @Test func `an integer with a calculation combines into one more node`() {
        let variable = W3C.CSS.Integer.substitution(.init("order"))
        #expect(variable.description == "var(--order)")
        #expect((variable + 1).description == "calc(var(--order) + 1)")
        #expect((-variable).description == "calc(-1 * var(--order))")
    }
}
