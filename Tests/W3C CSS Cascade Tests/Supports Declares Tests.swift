import Testing
import W3C_CSS_Selectors
import W3C_CSS_Shared
import W3C_CSS_Syntax

@testable import W3C_CSS_Cascade

@Suite
struct `Supports Declares Tests` {
    @Test
    func `a typed declaration as the condition`() {
        #expect(Supports.declares(All.unset).rawValue == "@supports (all: unset)")
        #expect(Supports.not(.declares(All.unset)).rawValue == "@supports not (all: unset)")
    }

    @Test
    func `conditions keep their closing parenthesis when joined or negated`() {
        let either = Supports.declares(All.unset).or(.declares(All.initial))
        #expect(either.rawValue == "@supports (all: unset) or (all: initial)")
        #expect(Supports.not(either).rawValue == "@supports not ((all: unset) or (all: initial))")
        #expect(Supports.declares(All.unset).and(.declares(All.initial)).rawValue == "@supports (all: unset) and (all: initial)")
    }

    @Test
    func `a supports rule holds its rules in one block`() {
        let rule = W3C.CSS.Rule.at(.init(Supports.not(.declares(All.unset)), [.qualified(.init("to", []))]))
        #expect(rule.description == "@supports not (all: unset) {\n  to { }\n}")
    }
}

@Suite struct `Supports Condition Tests` {
    @Test func `and inside or is in parentheses, and a selector is typed`() {
        let grid = Supports.declares(All.unset).and(.declares(All.initial))
        #expect(grid.or(.selector(.class("x"))).prelude == "((all: unset) and (all: initial)) or selector(.x)")
    }

    @Test func `an import holds under a supports condition`() {
        #expect(Import("a.css").supports(.declares(All.unset)).description == #"@import url("a.css") supports((all: unset));"#)
    }

    @Test func `layers are written as identifiers`() {
        #expect(Layer.declaring("reset", "base.forms").rule.description == "@layer reset, base.forms;")
        #expect((Layer.base / "forms").prelude == "base.forms")
    }
}
