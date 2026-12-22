import Testing
import W3C_CSS
import W3C_CSS_Variables

@Suite struct `Variable Assignment CSS Text Tests` {
    @Test func `custom properties start with two hyphens`() {
        #expect(W3C.CSS.Variable<Int>.Assignment.property == "--")
    }

    @Test func `an assignment of a css-wide keyword`() {
        #expect(W3C.CSS.Variable<Int>.Assignment.global(.revertLayer).description == "revert-layer")
        let gap: W3C.CSS.Variable<Int> = "gap"
        #expect(gap.assignment(W3C.CSS.Global.inherit).declaration.description == "--gap:inherit")
    }
}
