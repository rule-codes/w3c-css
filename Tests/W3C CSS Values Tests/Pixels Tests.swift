import Testing
import W3C_CSS
import W3C_CSS_Values

@Suite struct `Pixels Tests` {
    @Test func `whole pixels are written with the px unit`() {
        #expect(W3C.CSS.Pixels(1024).description == "1024px")
        #expect(W3C.CSS.Length(W3C.CSS.Pixels(12)) == .length(12, .px))
    }

    @Test func `a value with a fraction is not whole pixels`() {
        #expect(W3C.CSS.Pixels(exactly: 12) == 12)
        #expect(W3C.CSS.Pixels(exactly: 12.5) == nil)
        #expect(W3C.CSS.Pixels(exactly: .nan) == nil)
        #expect(W3C.CSS.Pixels(exactly: .infinity) == nil)
    }

    @Test func `a count past the supported range becomes the closest one in it`() {
        #expect(W3C.CSS.Pixels(UInt64.max) == .init(Int.max))
        #expect(W3C.CSS.Pixels(Int128.min) == .init(Int.min))
    }
}
