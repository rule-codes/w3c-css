import Testing
import W3C_CSS
import W3C_CSS_Lists

@Suite struct `Counter Range Tests` {
    @Test func `a counter value past the supported range becomes the closest one in it`() {
        #expect(W3C.CSS.CounterReset.Counter(name: "a", value: UInt64.max).value == .max)
        #expect(W3C.CSS.CounterIncrement.Counter(name: "a", value: Int128.min).value == .min)
        #expect(W3C.CSS.CounterSet.Counter(name: "a", value: UInt64.max).value == .max)
    }
}
