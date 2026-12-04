import Testing
public import W3C
import W3C_CSS_Images
public import W3C_CSS_Shared

@Suite struct `PaintOrder Tests` {
    @Test func `layers keep the order written`() {
        #expect(W3C.CSS.PaintOrder.order(.stroke, .fill).description == "stroke fill")
        #expect(W3C.CSS.PaintOrder.order(.markers, .stroke, .fill).description == "markers stroke fill")
    }

    @Test func `a path is one escaped string`() {
        #expect(W3C.CSS.D.path(#"M0 0"#).description == #"path("M0 0")"#)
    }
}
