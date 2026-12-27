import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

@Suite struct `FillOpacity Tests` {
    @Test(arguments: [(-1.0, "0"), (0, "0"), (0.256, "0.26"), (1, "1"), (1e300, "1"), (.nan, "1")])
    func `an opacity is written between 0 and 1`(value: Double, expected: String) {
        #expect(W3C.CSS.FillOpacity.number(.literal(value)).description == expected)
    }
}
