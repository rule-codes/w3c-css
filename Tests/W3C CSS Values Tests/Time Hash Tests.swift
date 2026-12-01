import Testing

@testable import W3C_CSS_Values

@Suite
struct `Time Hash Tests` {
    @Test
    func `equal times in different units hash alike`() {
        #expect(Time.s(1) == Time.ms(1000))
        #expect(Time.s(1).hashValue == Time.ms(1000).hashValue)
        #expect(Set([Time.s(1), Time.ms(1000)]).count == 1)
    }
}
