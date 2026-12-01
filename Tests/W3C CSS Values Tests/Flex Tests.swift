import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Flex Tests` {
    @Test(arguments: [(1.0, "1fr"), (2.5, "2.5fr"), (0.0, "0fr")])
    func `a flex is a number of fr units`(value: Double, expected: String) {
        #expect(Flex(value).description == expected)
        #expect(Flex(value) == .fr(value))
    }

    @Test func `a flex is made from an integer and from literals`() {
        let whole: Flex = 2
        let part: Flex = 1.5
        #expect(Flex(3) == .fr(3))
        #expect(whole == .fr(2))
        #expect(part == .fr(1.5))
    }

    @Test func `a flex takes a variable`() {
        #expect(Flex.substitution(.init("share")).description == "var(--share)")
    }
}
