import Testing
import W3C_CSS_BoxModel
import W3C_CSS_Shared

@Suite struct `Declaration Name Tests` {
    @Test func `a declaration holds its name as a typed name`() {
        let declaration = Width.auto.declaration
        #expect(declaration.name == Declaration.Name(Width.self))
        #expect(declaration.name == "width")
        #expect(declaration.description == "width:auto")
    }

    @Test func `a name read at run time is a custom property where it starts with two dashes`() {
        #expect(Declaration.Name("--side").text == "--side")
        #expect(Declaration.Name("-webkit-line-clamp").text == "-webkit-line-clamp")
    }
}
