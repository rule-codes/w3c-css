import Testing
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Substitution and Calculation Tests` {
    @Test func `every numeric type takes a custom property in its place`() {
        #expect(Length.variable("gap").description == "var(--gap)")
        #expect(Length.variable("gap", fallback: .px(4)).description == "var(--gap, 4px)")
        #expect(LengthPercentage.variable(W3C.CSS.Variable<Length>("gap")).description == "var(--gap)")
        #expect(Number.variable("k").description == "var(--k)")
        #expect(Percentage.variable("share").description == "var(--share)")
        #expect(Integer.variable("count").description == "var(--count)")
        #expect(Angle.variable("turn").description == "var(--turn)")
        #expect(Time.variable("pace", fallback: .s(0.2)).description == "var(--pace, 0.2s)")
        #expect(Frequency.variable("pitch").description == "var(--pitch)")
        #expect(Resolution.variable("density").description == "var(--density)")
        #expect(Flex.variable("share").description == "var(--share)")
        #expect(Color.variable("ink", fallback: .named(.black)).description == "var(--ink, black)")
    }

    @Test func `every numeric type takes a math function in its place`() {
        let sum = W3C.CSS.Calculation.sum(.percentage(100), .px(6))
        #expect(Length.calc(sum).description == "calc(100% + 6px)")
        #expect(LengthPercentage.calc(sum).description == "calc(100% + 6px)")
        #expect(Number.calc(.product(.number(2), .substitution("k"))).description == "calc(2 * var(--k))")
        #expect(Percentage.calc(.quotient(.percentage(100), .number(3))).description == "calc(100% / 3)")
        #expect(Integer.calc(.sum(.number(1), .substitution("n"))).description == "calc(1 + var(--n))")
        #expect(Angle.calc(.sum(.angle(.deg(90)), .angle(.turn(0.25)))).description == "calc(90deg + 0.25turn)")
        #expect(Time.calc(.product(.time(.s(0.2)), .number(2))).description == "calc(0.2s * 2)")
        #expect(AlphaValue.calc(.product(.number(0.6), .substitution("wash"))).description == "calc(0.6 * var(--wash))")
    }

    @Test func `min, max, clamp and env are written the same way on every type that takes a calculation`() {
        #expect(Length.clamp(.px(32), .vw(5), .px(42)).description == "clamp(32px, 5vw, 42px)")
        #expect(LengthPercentage.min(.px(280), .percentage(100)).description == "min(280px, 100%)")
        #expect(LengthPercentage.max(.px(20), .environment(.safeAreaInsetLeft, fallback: .px(0))).description == "max(20px, env(safe-area-inset-left, 0px))")
        #expect(Length.environment(.safeAreaInsetTop, or: .px(0)).description == "env(safe-area-inset-top, 0px)")
        #expect(Number.clamp(.number(0), .substitution("k"), .number(1)).description == "clamp(0, var(--k), 1)")
    }

    @Test func `arithmetic on a calculated number adds a node, and on literals computes`() {
        #expect((Number(2) * Number(3)).description == "6")
        #expect((Number.variable("k") * Number(3)).description == "calc(var(--k) * 3)")
        #expect((Percentage(50) + Percentage.variable("share")).description == "calc(50% + var(--share))")
        #expect((Time.variable("pace") * 2).description == "calc(var(--pace) * 2)")
    }

    @Test func `a typed custom property is a leaf of a calculation, with or without a fallback`() {
        let lit: W3C.CSS.Variable<Number> = "lit"
        #expect(W3C.CSS.Calculation.variable(lit).description == "var(--lit)")
        #expect(W3C.CSS.Calculation.variable(lit, fallback: .sum(.number(1), .number(2))).description == "var(--lit, 1 + 2)")
    }
}
