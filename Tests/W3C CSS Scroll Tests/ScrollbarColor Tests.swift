import Testing
import W3C_CSS
import W3C_CSS_Scroll
import W3C_CSS_Values

@Suite struct `ScrollbarColor Tests` {
    @Test func `a channel past the supported range becomes the closest one in it`() {
        let color = W3C.CSS.ScrollbarColor.rgb(
            thumbR: UInt64.max,
            thumbG: Int128.min,
            thumbB: 3,
            trackR: 4,
            trackG: UInt64.max,
            trackB: Int128.min
        )
        #expect(color == .colors(thumb: .rgb(.max, .min, 3), track: .rgb(4, .max, .min)))
    }
}
