import Testing
import W3C_CSS_Box_Model
import W3C_CSS_Shared

@Suite struct `Property Name Tests` {
    @Test func `max height and box decoration break are declared under their own names`() {
        #expect(W3C.CSS.MaxHeight.none.declaration.description == "max-height:none")
        #expect(W3C.CSS.BoxDecorationBreak.property == "box-decoration-break")
    }
}
