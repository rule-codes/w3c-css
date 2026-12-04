import Testing
import W3C_CSS_Shared
import W3C_CSS_Variables

@Suite struct `Variable Tests` {
    @Test func `a custom property is set by its declaration and read by var()`() {
        let width: W3C.CSS.Variable<Int> = "side"
        #expect(width(260).description == "--side:260")
        #expect(width.reference.description == "var(--side)")
    }

    @Test func `a reference states the value to use where the property is not set`() {
        let width: W3C.CSS.Variable<Int> = "side"
        #expect(width.reference(fallback: 52).description == "var(--side, 52)")
    }

    @Test func `a name is the same with or without its two dashes`() {
        #expect(W3C.CSS.Variable<Int>("--side") == W3C.CSS.Variable<Int>("side"))
    }

    @Test func `a CSS-wide keyword is one of five, and a reference is not one of them`() {
        #expect(W3C.CSS.Global.keywords.map(\.description) == ["inherit", "initial", "revert", "revert-layer", "unset"])
        #expect(W3C.CSS.Global.substitution("side").description == "var(--side)")
    }
}

@Suite struct `Assignment Tests` {
    @Test func `an assignment declares the custom property under the variable's name`() {
        let side = W3C.CSS.Variable<Int>("side")
        #expect(side.assignment(52).declaration.description == "--side:52")
        #expect(side.assignment(52).important.declaration.description == "--side:52!important")
    }

    @Test func `a custom property takes a CSS-wide keyword or another custom property`() {
        let side = W3C.CSS.Variable<Int>("side")
        #expect(side.assignment(.inherit).declaration.description == "--side:inherit")
        #expect(side.assignment(.substitution("other")).declaration.description == "--side:var(--other)")
    }

    @Test func `a declaration keeps its property and value apart`() {
        let declaration = W3C.CSS.Variable<Int>("side").assignment(52).important.declaration
        #expect(declaration.name == "--side")
        #expect(declaration.value == "52")
        #expect(declaration.isImportant)
    }
}
