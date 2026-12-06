import Testing
import W3C_CSS
import W3C_CSS_Grid

@Suite struct `GridTemplateAreas Tests` {
    @Test func `each row is an escaped string`() {
        #expect(W3C.CSS.GridTemplateAreas.areas(["a b", #"c"d"#]).description == #""a b" "c\"d""#)
    }
}
