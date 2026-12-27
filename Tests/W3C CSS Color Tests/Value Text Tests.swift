import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Syntax
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `Appearance is written as CSS spells it`() {
        let values: [W3C.CSS.Appearance] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Color.Property is written as CSS spells it`() {
        let values: [W3C.CSS.Color.Property] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ColorInterpolation is written as CSS spells it`() {
        let values: [W3C.CSS.ColorInterpolation] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ColorScheme is written as CSS spells it`() {
        let values: [W3C.CSS.ColorScheme] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FloodColor is written as CSS spells it`() {
        let values: [W3C.CSS.FloodColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FloodOpacity is written as CSS spells it`() {
        let values: [W3C.CSS.FloodOpacity] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `LightingColor is written as CSS spells it`() {
        let values: [W3C.CSS.LightingColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Opacity is written as CSS spells it`() {
        let values: [W3C.CSS.Opacity] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
