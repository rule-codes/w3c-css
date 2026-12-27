import Testing
import W3C
import W3C_CSS
import W3C_CSSOM
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `a calculation is made of a length or another calculation`() {
        let sum = W3C.CSS.Calculation.sum(.length(1, .px), .length(2, .em))
        #expect(W3C.CSS.Calculation(W3C.CSS.LengthPercentage.length(.px(3))) == .length(3, .px))
        #expect(W3C.CSS.Calculation(W3C.CSS.LengthPercentage.calculation(sum)) == sum)
        #expect(W3C.CSS.Calculation(W3C.CSS.LengthPercentage.length(.auto)) == nil)
        #expect(W3C.CSS.Calculation.flex(.fr(2)).description == "2fr")
    }

    @Test func `a calculation inside a value takes no second calc`() {
        let sum = W3C.CSS.Calculation.sum(.number(1), .number(2))
        #expect(W3C.CSS.Calculation.product(sum, .number(3)).description == "calc((1 + 2) * 3)")
        #expect(W3C.CSS.Calculation.number(.calculation(sum)).description == "calc(1 + 2)")
        #expect(W3C.CSS.Calculation.percentage(.calculation(sum)).description == "calc(1 + 2)")
        #expect(W3C.CSS.Calculation.time(.calculation(sum)).description == "calc(1 + 2)")
        #expect(W3C.CSS.Calculation.minimum([.number(.calculation(sum)), .number(3)]).description == "min(1 + 2, 3)")
    }

    @Test func `a calculated hue has no degrees`() {
        let sum = W3C.CSS.Calculation.sum(.number(1), .number(2))
        #expect(W3C.CSS.Hue.number(.calculation(sum)).normalizedDegrees() == nil)
        #expect(W3C.CSS.Hue.angle(.calculation(sum)).normalizedDegrees() == nil)
        #expect(W3C.CSS.Hue.number(-90).normalizedDegrees() == 270)
    }

    @Test func `lengths of the same form compare by value`() {
        let sum = W3C.CSS.Calculation.sum(.length(1, .px), .length(2, .em))
        #expect(W3C.CSS.Length.calculation(sum) == .calculation(sum))
        #expect(W3C.CSS.Length.calculation(sum) != .calculation(.length(1, .px)))
        #expect(W3C.CSS.Length.global(.inherit) == .global(.inherit))
        #expect(W3C.CSS.Length.global(.inherit) != .global(.unset))
    }

    @Test func `a value that is divided divides its calculation`() {
        let sum = W3C.CSS.Calculation.sum(.length(1, .px), .length(2, .em))
        #expect((W3C.CSS.Length.calculation(sum) / 2.0).description == "calc((1px + 2em) / 2)")
        #expect(W3C.CSS.Length.auto / 2.0 == .auto)
        #expect((W3C.CSS.Percentage.calculation(sum) / 2.0).description == "calc((1px + 2em) / 2)")
        #expect(W3C.CSS.Time.ms(3) / 2.0 == .ms(1.5))
        #expect((W3C.CSS.Time.calculation(sum) / 2.0).description == "calc((1px + 2em) / 2)")
    }

    @Test func `a difference with a calculation is a calculation`() {
        let variable = W3C.CSS.Substitution("x")
        #expect((W3C.CSS.Integer.substitution(variable) - 1).description == "calc(var(--x) - 1)")
        #expect((W3C.CSS.Percentage.substitution(variable) - 1).description == "calc(var(--x) - 1%)")
    }

    @Test func `a calculated percentage is written as its calculation`() {
        #expect(String(W3C.CSS.Percentage.substitution(.init("x"))) == "var(--x)")
    }

    @Test func `times that are equal hash alike`() {
        let sum = W3C.CSS.Calculation.sum(.number(1), .number(2))
        #expect(Set([W3C.CSS.Time.calculation(sum), .calculation(sum), .s(1), .ms(1000)]).count == 2)
    }

    @Test func `a hex color starts with a number sign`() {
        #expect(W3C.CSS.HexColor("ff0000").isValid)
        #expect(!W3C.CSS.HexColor("ff00").value.isEmpty)
        #expect(!W3C.CSS.HexColor("ff000").isValid)
    }

    @Test func `a side of a ratio is not negative`() throws {
        #expect(throws: W3C.CSS.Ratio.Error.self) { try W3C.CSS.Ratio(-1.0, 1.0) }
        #expect(throws: W3C.CSS.Ratio.Error.self) { try W3C.CSS.Ratio(1.0, -1.0) }
    }

    @Test func `an anchor size falls back`() {
        #expect(W3C.CSS.Anchor.Size(nil, .width, fallback: .px(4)).description == "anchor-size(width, 4px)")
    }

    @Test func `a sum of percentages or of times takes no second calc`() {
        let sum = W3C.CSS.Calculation.sum(.number(1), .number(2))
        #expect(W3C.CSS.Calculation.minimum([.percentage(.calculation(sum)), .time(.calculation(sum))]).description == "min(1 + 2, 1 + 2)")
    }
}
