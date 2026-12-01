import Testing
import W3C_CSS_Images

@Suite struct `PaintOrder Tests` {
    @Test func `layers keep the order written`() {
        #expect(PaintOrder.order(.stroke, .fill).description == "stroke fill")
        #expect(PaintOrder.order(.markers, .stroke, .fill).description == "markers stroke fill")
    }

    @Test func `a path is one escaped string`() {
        #expect(D.path(#"M0 0"#).description == #"path("M0 0")"#)
    }
}
