import Testing
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS.Length {
    @Suite struct Substitution {
        @Test func `every numeric type takes a custom property in its place`() {
            #expect(W3C.CSS.Length.variable("gap").description == "var(--gap)")
            #expect(W3C.CSS.Length.variable("gap", fallback: .px(4)).description == "var(--gap, 4px)")
            #expect(W3C.CSS.LengthPercentage.variable(W3C.CSS.Variable<W3C.CSS.Length>("gap")).description == "var(--gap)")
            #expect(W3C.CSS.Number.variable("k").description == "var(--k)")
            #expect(W3C.CSS.Percentage.variable("share").description == "var(--share)")
            #expect(W3C.CSS.Integer.variable("count").description == "var(--count)")
            #expect(W3C.CSS.Angle.variable("turn").description == "var(--turn)")
            #expect(W3C.CSS.Time.variable("pace", fallback: .s(0.2)).description == "var(--pace, 0.2s)")
            #expect(W3C.CSS.Frequency.variable("pitch").description == "var(--pitch)")
            #expect(W3C.CSS.Resolution.variable("density").description == "var(--density)")
            #expect(W3C.CSS.Flex.variable("share").description == "var(--share)")
            #expect(W3C.CSS.Color.variable("ink", fallback: .named(.black)).description == "var(--ink, black)")
        }

        @Test func `every numeric type takes a math function in its place`() {
            let sum = W3C.CSS.Calculation.sum(.percentage(100), .px(6))
            #expect(W3C.CSS.Length.calc(sum).description == "calc(100% + 6px)")
            #expect(W3C.CSS.LengthPercentage.calc(sum).description == "calc(100% + 6px)")
            #expect(W3C.CSS.Number.calc(.product(.number(2), .substitution("k"))).description == "calc(2 * var(--k))")
            #expect(W3C.CSS.Percentage.calc(.quotient(.percentage(100), .number(3))).description == "calc(100% / 3)")
            #expect(W3C.CSS.Integer.calc(.sum(.number(1), .substitution("n"))).description == "calc(1 + var(--n))")
            #expect(W3C.CSS.Angle.calc(.sum(.angle(.deg(90)), .angle(.turn(0.25)))).description == "calc(90deg + 0.25turn)")
            #expect(W3C.CSS.Time.calc(.product(.time(.s(0.2)), .number(2))).description == "calc(0.2s * 2)")
            #expect(W3C.CSS.AlphaValue.calc(.product(.number(0.6), .substitution("wash"))).description == "calc(0.6 * var(--wash))")
        }

        @Test func `min, max, clamp and env are written the same way on every type that takes a calculation`() {
            #expect(W3C.CSS.Length.clamp(.px(32), .vw(5), .px(42)).description == "clamp(32px, 5vw, 42px)")
            #expect(W3C.CSS.LengthPercentage.min(.px(280), .percentage(100)).description == "min(280px, 100%)")
            #expect(W3C.CSS.LengthPercentage.max(.px(20), .environment(.safeAreaInsetLeft, fallback: .px(0))).description == "max(20px, env(safe-area-inset-left, 0px))")
            #expect(W3C.CSS.Length.environment(.safeAreaInsetTop, or: .px(0)).description == "env(safe-area-inset-top, 0px)")
            #expect(W3C.CSS.Number.clamp(.number(0), .substitution("k"), .number(1)).description == "clamp(0, var(--k), 1)")
        }

        @Test func `arithmetic on a calculated number adds a node, and on literals computes`() {
            #expect((W3C.CSS.Number(2) * W3C.CSS.Number(3)).description == "6")
            #expect((W3C.CSS.Number.variable("k") * W3C.CSS.Number(3)).description == "calc(var(--k) * 3)")
            #expect((W3C.CSS.Percentage(50) + W3C.CSS.Percentage.variable("share")).description == "calc(50% + var(--share))")
            #expect((W3C.CSS.Time.variable("pace") * 2).description == "calc(var(--pace) * 2)")
        }

        @Test func `a typed custom property is a leaf of a calculation, with or without a fallback`() {
            let lit: W3C.CSS.Variable<W3C.CSS.Number> = "lit"
            #expect(W3C.CSS.Calculation.variable(lit).description == "var(--lit)")
            #expect(W3C.CSS.Calculation.variable(lit, fallback: .sum(.number(1), .number(2))).description == "var(--lit, 1 + 2)")
        }
    }
}
