import Testing
import W3C_CSS
import W3C_CSS_Values
import W3C_CSS_Variables

enum `Values CSS Text Tests` {}

extension `Values CSS Text Tests` {

    struct Amount: W3C.CSS.NumberConvertible {
        var amount: W3C.CSS.Number

        static func number(_ amount: W3C.CSS.Number) -> Self { .init(amount: amount) }
    }

    @Suite
    struct Test {

        @Test
        func `a number-taking value is built from a number, a double or an integer`() {
            let number: W3C.CSS.Number = .literal(0.25)
            let fraction: Double = 2.5
            let whole: Int = 4

            #expect(`Values CSS Text Tests`.Amount(number).amount.description == "0.25")
            #expect(`Values CSS Text Tests`.Amount(fraction).amount.description == "2.5")
            #expect(`Values CSS Text Tests`.Amount(whole).amount.description == "4")
            #expect(`Values CSS Text Tests`.Amount.zero.amount.description == "0")
            #expect(`Values CSS Text Tests`.Amount.one.amount.description == "1")
            #expect(`Values CSS Text Tests`.Amount.calc(.sum(.number(1), .number(2))).amount.description == "calc(1 + 2)")
        }

        @Test
        func `an alpha value and a number-percentage take a variable`() {
            #expect(W3C.CSS.AlphaValue.substitution("a").description == "var(--a)")
            #expect(W3C.CSS.NumberPercentage.substitution("n").description == "var(--n)")
            #expect(W3C.CSS.NumberPercentage.calc(.sum(.number(1), .number(2))).description == "calc(1 + 2)")
            #expect(W3C.CSS.LengthPercentage.substitution("gap").description == "var(--gap)")
        }

        @Test
        func `a hue takes an angle and a calculation`() {
            let angle: W3C.CSS.Angle = .deg(90)
            let fraction: W3C.CSS.Hue = 120.5

            #expect(W3C.CSS.Hue(angle).description == "90deg")
            #expect(fraction.description == "120.5")
            #expect(W3C.CSS.Hue.calc(.sum(.angle(.deg(10)), .angle(.turn(0.5)))).description == "calc(10deg + 0.5turn)")
        }

        @Test
        func `a calculation is written inside calc() only where it is an operation`() {
            let half: W3C.CSS.LengthPercentage = .percentage(.literal(50))

            #expect(W3C.CSS.Calculation.calc(.sum(.length(1, .px), .length(2, .em))).description == "calc(1px + 2em)")
            #expect(W3C.CSS.Calculation(half)?.description == "50%")
            #expect(W3C.CSS.Calculation.percentage(.literal(50)).description == "50%")
            #expect(W3C.CSS.Calculation.number(.literal(2)).description == "2")
            #expect(W3C.CSS.Calculation.time(.s(1)).description == "1s")
        }

        @Test
        func `an environment variable with no fallback is env() of its name`() {
            #expect(W3C.CSS.Calculation.environment(.safeAreaInsetTop).description == "env(safe-area-inset-top)")
        }

        @Test
        func `a keyword is no math operand and stands as a zero length`() {
            let auto: W3C.CSS.Length = .auto

            #expect(W3C.CSS.Calculation.length(auto).description == "0px")
            #expect(W3C.CSS.Calculation.sum(.length(auto), .length(1, .px)).description == "calc(0px + 1px)")
        }

        @Test
        func `a flex and a frequency take a calculation`() {
            #expect(W3C.CSS.Flex.calc(.substitution("share")).description == "var(--share)")
            #expect(W3C.CSS.Frequency.calc(.sum(.frequency(.hz(1)), .frequency(.khz(2)))).description == "calc(1Hz + 2kHz)")
        }

        @Test
        func `arithmetic on a variable number is a calculation`() {
            let variable = W3C.CSS.Number.calculation(.substitution("n"))
            let two: W3C.CSS.Number = .literal(2)

            #expect((variable - two).description == "calc(var(--n) - 2)")
            #expect((variable / two).description == "calc(var(--n) / 2)")
            #expect((-variable).description == "calc(-1 * var(--n))")
        }

        @Test
        func `a time less a variable time is a calculation`() {
            let variable = W3C.CSS.Time.calculation(.substitution("delay"))
            let step: W3C.CSS.Time = .ms(200)

            #expect((variable - step).description == "calc(var(--delay) - 200ms)")
        }

        @Test
        func `a length is changed in place`() {
            let two = W3C.CSS.Length.px(2)

            var length = W3C.CSS.Length.px(4)
            length += two
            #expect(length.description == "6px")
            length -= two
            #expect(length.description == "4px")
            length *= two
            #expect(length.description == "8px")

            var mixed = W3C.CSS.Length.px(4)
            mixed += W3C.CSS.Length.em(1)
            #expect(mixed.description == "calc(4px + 1em)")
        }

        @Test
        func `a length has a magnitude and is exact from an integer`() {
            let count: Int = 7

            #expect(W3C.CSS.Length.px(-4).magnitude == 4)
            #expect(W3C.CSS.Length.auto.magnitude == 0)
            #expect(W3C.CSS.Length(exactly: count)?.description == "7px")
        }

        @Test
        func `pixels are ordered by their count`() {
            let small = W3C.CSS.Pixels(2)
            let large = W3C.CSS.Pixels(3)

            #expect(small < large)
            #expect([large, small].sorted().map(\.description) == ["2px", "3px"])
        }

        @Test
        func `a position is a length or a percentage`() {
            let half: W3C.CSS.LengthPercentage = .percentage(.literal(50))

            #expect(W3C.CSS.Position.lengthPercentage(half).description == "50%")
            #expect(W3C.CSS.Position(half).description == "50%")
        }

        @Test
        func `a ratio of one integer is written as that number`() throws {
            let width: Int = 2

            #expect(try W3C.CSS.Ratio(width).description == "2")
        }
    }
}
