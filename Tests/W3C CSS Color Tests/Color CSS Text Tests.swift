import Testing
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Color CSS Text Tests` {
    @Test func `a color property takes a color variable`() {
        let accent = W3C.CSS.Variable<W3C.CSS.Color>("accent")
        let fallback: W3C.CSS.Color = .named(.red)

        #expect(W3C.CSS.Color.Property.variable(accent).description == "var(--accent)")
        #expect(W3C.CSS.Color.Property.variable(accent, fallback: fallback).description == "var(--accent, red)")
    }

    @Test func `color-interpolation-filters names a color space`() {
        let values: [W3C.CSS.ColorInterpolationFilters] = [.auto, .sRGB, .linearRGB, .global(.inherit)]

        #expect(values.map(\.description) == ["auto", "sRGB", "linearRGB", "inherit"])
    }
}
