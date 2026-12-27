import Testing
import W3C_CSS
import W3C_CSS_Cascade
import W3C_CSS_Selectors
import W3C_CSS_Syntax

@Suite struct `Value Form Tests` {
    @Test func `conditions of one kind join without parentheses`() {
        let a = W3C.CSS.Supports.property("a", "1")
        let b = W3C.CSS.Supports.property("b", "2")
        let c = W3C.CSS.Supports.property("c", "3")
        let d = W3C.CSS.Supports.property("d", "4")
        #expect(a.and(b).and(c).condition.description == "(a: 1) and (b: 2) and (c: 3)")
        #expect(a.and(b.and(c)).condition.description == "(a: 1) and (b: 2) and (c: 3)")
        #expect(a.and(b).and(c.and(d)).condition.description == "(a: 1) and (b: 2) and (c: 3) and (d: 4)")
        #expect(a.or(b).or(c).condition.description == "(a: 1) or (b: 2) or (c: 3)")
        #expect(a.or(b.or(c)).condition.description == "(a: 1) or (b: 2) or (c: 3)")
        #expect(a.or(b).or(c.or(d)).condition.description == "(a: 1) or (b: 2) or (c: 3) or (d: 4)")
        #expect(a.and(b).or(c).condition.description == "((a: 1) and (b: 2)) or (c: 3)")
    }

    @Test func `a list of one condition is that condition`() {
        let one = W3C.CSS.Supports.Condition.declaration(.init(name: "a", value: "1", isImportant: true))
        #expect(W3C.CSS.Supports.Condition.not(.and([one])).description == "not (a: 1 !important)")
        #expect(W3C.CSS.Supports.Condition.not(.or([one])).description == "not (a: 1 !important)")
        #expect(W3C.CSS.Supports.Condition.not(.not(one)).description == "not (not (a: 1 !important))")
    }

    @Test func `a layer without a name has no path`() {
        #expect(W3C.CSS.Layer("").prelude.isEmpty)
    }
}
