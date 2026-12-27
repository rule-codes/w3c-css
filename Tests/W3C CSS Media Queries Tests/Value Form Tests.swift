import Testing
import W3C
import W3C_CSS
import W3C_CSS_Media_Queries
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `conditions of one kind join without parentheses`() {
        let a = W3C.CSS.Media([.condition(.feature("a"))])
        let b = W3C.CSS.Media([.condition(.feature("b", "2"))])
        let c = W3C.CSS.Media([.condition(.feature("c"))])
        #expect(a.and(b).and(c).prelude == "(a) and (b: 2) and (c)")
        #expect(a.and(b.and(c)).prelude == "(a) and (b: 2) and (c)")
        #expect(a.and(b).and(b.and(c)).prelude == "(a) and (b: 2) and (b: 2) and (c)")
    }

    @Test func `a list of one condition is that condition`() {
        #expect(W3C.CSS.Media.Condition.not(.and([.feature("a")])).description == "not (a)")
        #expect(W3C.CSS.Media.Condition.not(.or([.feature("a")])).description == "not (a)")
        #expect(W3C.CSS.Media.Condition.not(.or([.feature("a"), .feature("b")])).description == "not ((a) or (b))")
    }

    @Test func `nothing to join leaves the query as it is`() {
        #expect(W3C.CSS.Media.dark.and(nil) == .dark)
        #expect(W3C.CSS.Media.dark.or(nil) == .dark)
        #expect(W3C.CSS.Media.dark.only() == .dark)
    }

    @Test func `a query that is negated twice is itself`() {
        #expect(W3C.CSS.Media.print.not().prelude == "not print")
        #expect(W3C.CSS.Media.print.not().not() == .print)
    }

    @Test func `two negations of one type join to one`() {
        let a = W3C.CSS.Media([.type(.print, .not, .feature("a"))])
        let b = W3C.CSS.Media([.type(.print, .not, .feature("b"))])
        #expect(a.and(b).prelude == "not print and ((a) or (b))")
        #expect(W3C.CSS.Media.print.not().and(b).prelude == "not print")
    }
}
