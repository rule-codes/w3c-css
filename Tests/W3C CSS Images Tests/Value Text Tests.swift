import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `D is written as CSS spells it`() {
        let values: [W3C.CSS.D] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `PaintOrder is written as CSS spells it`() {
        let values: [W3C.CSS.PaintOrder] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `StopOpacity is written as CSS spells it`() {
        let values: [W3C.CSS.StopOpacity] = [.number(.literal(1.5))]
        #expect(values.map(\.description) == ["1"])
    }

    @Test func `StrokeOpacity is written as CSS spells it`() {
        let values: [W3C.CSS.StrokeOpacity] = [.number(.literal(1.5))]
        #expect(values.map(\.description) == ["1"])
    }
}
