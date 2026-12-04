import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Values

@Suite
struct `Time Hash Tests` {
    @Test
    func `equal times in different units hash alike`() {
        #expect(W3C.CSS.Time.s(1) == W3C.CSS.Time.ms(1000))
        #expect(W3C.CSS.Time.s(1).hashValue == W3C.CSS.Time.ms(1000).hashValue)
        #expect(Set([W3C.CSS.Time.s(1), W3C.CSS.Time.ms(1000)]).count == 1)
    }
}
