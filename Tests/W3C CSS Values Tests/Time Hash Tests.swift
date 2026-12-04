import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Values

extension W3C.CSS.Time {
    @Suite
    struct Hashing {
        @Test
        func `equal times in different units hash alike`() {
            #expect(W3C.CSS.Time.s(1) == W3C.CSS.Time.ms(1000))
            #expect(W3C.CSS.Time.s(1).hashValue == W3C.CSS.Time.ms(1000).hashValue)
            #expect(Set([W3C.CSS.Time.s(1), W3C.CSS.Time.ms(1000)]).count == 1)
        }
    }
}
