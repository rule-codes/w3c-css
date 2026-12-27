import Testing
import W3C_CSS
import W3C_CSS_Grid

@Suite struct `GridLine Tests` {
    @Test func `a line past the supported range becomes the closest one in it`() {
        #expect(W3C.CSS.GridLine(UInt64.max) == .init(Int.max))
        #expect(W3C.CSS.GridLine(Int128.min) == .init(Int.min))
    }

    @Test func `a line counted from the end is negative`() {
        #expect(W3C.CSS.GridLine.end(2) == .init(-2))
        #expect(W3C.CSS.GridLine.end(-2) == .init(-2))
        #expect(W3C.CSS.GridLine.end(UInt64.max) == .init(-Int.max))
        #expect(W3C.CSS.GridLine.end(Int128.min) == .init(Int.min))
    }
}
