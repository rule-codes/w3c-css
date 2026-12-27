import Cardinal
import Testing
import W3C_CSS
import W3C_CSS_Selectors

@Suite struct `Selector Range Tests` {
    @Test func `a step or an offset past the supported range becomes the closest one in it`() {
        let nth = W3C.CSS.Selector.Nth(step: UInt64.max, offset: Int128.min)
        #expect(nth.step == .max)
        #expect(nth.offset == .min)
    }

    @Test func `a specificity stops at the largest count`() {
        let largest = W3C.CSS.Selector.Specificity(ids: .max, classes: .max, types: .max)
        #expect(largest + .init(ids: 1, classes: 1, types: 1) == largest)
        #expect(W3C.CSS.Selector.Specificity(ids: 1, classes: 2, types: 3) + .init(ids: 4, classes: 5, types: 6) == .init(ids: 5, classes: 7, types: 9))
    }

    @Test(arguments: [
        ("n-3", 1, -3), ("n - 3", 1, -3), ("n- 3", 1, -3), ("n+0", 1, 0), ("2n + 4", 2, 4), ("n-9223372036854775808", 1, Int.min),
        ("-n+9223372036854775807", -1, .max),
    ])
    func `the offset after n has its sign`(text: String, step: Int, offset: Int) throws {
        let nth = try W3C.CSS.Selector.Nth(parsing: text)
        #expect(nth.step == step)
        #expect(nth.offset == offset)
    }

    @Test(arguments: ["n-9223372036854775809", "n+9223372036854775808", "n - -3", "n + +3", "n-3x", "n--3", "99999999999999999999"])
    func `an offset that is no integer in range is refused`(text: String) {
        #expect(throws: W3C.CSS.Selector.Error.self) { try W3C.CSS.Selector.Nth(parsing: text) }
    }
}
