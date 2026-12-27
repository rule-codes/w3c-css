import Testing
import W3C_CSS
import W3C_CSS_Selectors
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `an import into a layer without a name`() {
        #expect(W3C.CSS.Import(url: "a.css").layer().prelude == "url(\"a.css\") layer")
    }

    @Test func `a property says whether it inherits`() {
        #expect(W3C.CSS.Rule.Property("--a").inherits(.inherited).descriptors.map(\.value) == ["true"])
    }
}
