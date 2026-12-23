import Testing
import W3C_CSS
import W3C_CSS_Cascade
import W3C_CSS_Syntax

@Suite struct `Layer and Font Condition CSS Text Tests` {
    @Test func `an anonymous layer is a block without a name`() {
        #expect(W3C.CSS.Layer().prelude.isEmpty)
        #expect(W3C.CSS.Layer().rule.description == "@layer {\n}")
    }

    @Test func `nested layer names are joined with a full stop`() {
        #expect(W3C.CSS.Layer.nested("base", "forms").rule.description == "@layer base.forms;")
        #expect((W3C.CSS.Layer.anonymous / "forms").prelude == "forms")
        #expect((W3C.CSS.Layer.base / W3C.CSS.Layer()).prelude == "base")
    }

    @Test func `font conditions of a supports rule`() {
        #expect(W3C.CSS.Supports.fontTech(.colorCOLRv1).description == "font-tech(color-COLRv1)")
        #expect(W3C.CSS.Supports.fontFormat(.woff2).description == "font-format(woff2)")
    }
}
