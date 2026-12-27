import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `a calculated fill opacity is written`() {
        #expect(W3C.CSS.FillOpacity.number(.calc(.sum(.number(1), .number(2)))).description == "calc(1 + 2)")
    }

    @Test func `an empty paint order is normal`() {
        #expect(W3C.CSS.PaintOrder.custom([]).description == "normal")
    }

    @Test func `a radial gradient has a radius`() {
        #expect(W3C.CSS.Gradient.radial(options: .init(size: .explicit(radius: .px(4))), colorStops: [.init(.named(.red)), .init(.named(.blue))]).description == "radial-gradient(4px, red, blue)")
    }

    @Test func `a calculated opacity is written as its calculation`() {
        #expect(W3C.CSS.StopOpacity.number(.substitution(.init("x"))).description == "var(--x)")
        #expect(W3C.CSS.StrokeOpacity.number(.substitution(.init("x"))).description == "var(--x)")
    }
}
