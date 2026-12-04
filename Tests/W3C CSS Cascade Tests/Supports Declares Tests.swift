import Testing
import W3C_CSS_Selectors
import W3C_CSS_Shared
import W3C_CSS_Syntax

@testable import W3C_CSS_Cascade

extension W3C.CSS.Supports {
    @Suite
    struct Declaring {
        @Test
        func `a typed declaration as the condition`() {
            #expect(W3C.CSS.Supports.declares(W3C.CSS.All.unset).rawValue == "@supports (all: unset)")
            #expect(W3C.CSS.Supports.not(.declares(W3C.CSS.All.unset)).rawValue == "@supports not (all: unset)")
        }

        @Test
        func `conditions keep their closing parenthesis when joined or negated`() {
            let either = W3C.CSS.Supports.declares(W3C.CSS.All.unset).or(.declares(W3C.CSS.All.initial))
            #expect(either.rawValue == "@supports (all: unset) or (all: initial)")
            #expect(W3C.CSS.Supports.not(either).rawValue == "@supports not ((all: unset) or (all: initial))")
            #expect(W3C.CSS.Supports.declares(W3C.CSS.All.unset).and(.declares(W3C.CSS.All.initial)).rawValue == "@supports (all: unset) and (all: initial)")
        }

        @Test
        func `a supports rule holds its rules in one block`() {
            let rule = W3C.CSS.Rule.at(.init(W3C.CSS.Supports.not(.declares(W3C.CSS.All.unset)), [.qualified(.init("to", []))]))
            #expect(rule.description == "@supports not (all: unset) {\n  to { }\n}")
        }
    }
}

extension W3C.CSS.Supports {
    @Suite struct Conditions {
        @Test func `and inside or is in parentheses, and a selector is typed`() {
            let grid = W3C.CSS.Supports.declares(W3C.CSS.All.unset).and(.declares(W3C.CSS.All.initial))
            #expect(grid.or(.selector(.class("x"))).prelude == "((all: unset) and (all: initial)) or selector(.x)")
        }

        @Test func `an import holds under a supports condition`() {
            #expect(W3C.CSS.Import("a.css").supports(.declares(W3C.CSS.All.unset)).description == #"@import url("a.css") supports((all: unset));"#)
        }

        @Test func `layers are written as identifiers`() {
            #expect(W3C.CSS.Layer.declaring("reset", "base.forms").rule.description == "@layer reset, base.forms;")
            #expect((W3C.CSS.Layer.base / "forms").prelude == "base.forms")
        }
    }
}
