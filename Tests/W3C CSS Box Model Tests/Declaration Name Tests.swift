import Testing
import W3C_CSS_Box_Model
import W3C_CSS_Shared

extension W3C.CSS.Declaration {
    @Suite struct Naming {
        @Test func `a declaration holds its name as a typed name`() {
            let declaration = W3C.CSS.Width.auto.declaration
            #expect(declaration.name == W3C.CSS.Declaration.Name(W3C.CSS.Width.self))
            #expect(declaration.name == "width")
            #expect(declaration.description == "width:auto")
        }

        @Test func `a name read at run time is a custom property where it starts with two dashes`() {
            #expect(W3C.CSS.Declaration.Name("--side").text == "--side")
            #expect(W3C.CSS.Declaration.Name("-webkit-line-clamp").text == "-webkit-line-clamp")
        }
    }
}
