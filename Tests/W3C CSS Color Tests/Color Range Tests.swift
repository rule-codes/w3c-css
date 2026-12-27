import Testing
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Color Range Tests` {
    @Test func `a channel past the supported range becomes the closest one in it`() {
        #expect(W3C.CSS.Color.rgb(red: UInt64.max, green: Int128.min, blue: 3) == .rgb(.max, .min, 3))
        #expect(W3C.CSS.Color.rgba(red: UInt64.max, green: Int128.min, blue: 3, alpha: 0.5) == .rgba(.max, .min, 3, 0.5))
    }

    @Test(arguments: [(0.0, "00"), (-1, "00"), (.nan, "00"), (0.5, "80"), (1, "ff"), (2, "ff"), (.infinity, "ff"), (0.998, "fe")])
    func `the alpha of a hex color is held between 0 and 1`(alpha: Double, digits: String) {
        #expect(W3C.CSS.HexColor.rgba(1, 2, 3, alpha).value.lowercased() == "#010203" + digits)
    }

    @Test(arguments: [(1e300, "1e+300"), (-3, "-3"), (0.256, "0.26"), (1, "1"), (-0.0, "0"), (.infinity, "inf")])
    func `an opacity of any size is written`(value: Double, expected: String) {
        #expect(W3C.CSS.Opacity.number(.literal(value)).description == expected)
    }
}
