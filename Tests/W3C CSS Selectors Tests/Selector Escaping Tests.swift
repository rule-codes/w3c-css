import Testing
import W3C_CSS_Selectors
import W3C_CSS_Shared

extension W3C.CSS.Selector {
    @Suite struct Escaping {
        @Test func `class and ID names are serialized as identifiers`() {
            #expect(W3C.CSS.Selector.class("1col").description == #".\31 col"#)
            #expect(W3C.CSS.Selector.id("a b").description == #"#a\ b"#)
            #expect(W3C.CSS.ClassSelector("w-1/2").description == #".w-1\/2"#)
            #expect(W3C.CSS.IDSelector("x:y").description == #"#x\:y"#)
        }

        @Test func `an attribute value is serialized as a string`() {
            #expect(W3C.CSS.Selector.attribute("title", .equal, #"say "hi""#).description == #"[title="say \"hi\""]"#)
            #expect(W3C.CSS.AttributeSelector(attribute: "lang", value: "en", operator: .hyphenMatch, caseInsensitive: true).description == #"[lang|="en" i]"#)
        }
    }
}
