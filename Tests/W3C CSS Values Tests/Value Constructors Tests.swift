import Testing
import W3C_CSS
import W3C_CSS_Values
import W3C_CSS_Variables

enum `Value Constructors Tests` {}

extension `Value Constructors Tests` {

    struct Stroke: W3C.CSS.LineStyleConvertible {
        var style: W3C.CSS.LineStyle

        static func lineStyle(_ style: W3C.CSS.LineStyle) -> Self { .init(style: style) }
    }

    struct Share: W3C.CSS.PercentageConvertible {
        var share: W3C.CSS.Percentage

        static func percentage(_ share: W3C.CSS.Percentage) -> Self { .init(share: share) }
    }

    @Suite
    struct Test {

        @Test(arguments: [
            (W3C.CSS.Size.vh(1), "1vh"),
            (.vmin(1), "1vmin"),
            (.vmax(1), "1vmax"),
            (.cm(1), "1cm"),
            (.mm(1), "1mm"),
            (.pt(1), "1pt"),
            (.pc(1), "1pc"),
            (.ex(1), "1ex"),
            (.lh(1), "1lh"),
            (.q(1), "1q"),
            (.cap(1), "1cap"),
            (.ic(1), "1ic"),
            (.rlh(1), "1rlh"),
            (.dvw(1), "1dvw"),
            (.svw(1), "1svw"),
            (.svh(1), "1svh"),
            (.lvw(1), "1lvw"),
            (.lvh(1), "1lvh"),
            (.width(2), "2px"),
            (.height(3), "3px"),
            (.size(width: 2, height: 3), "2px 3px"),
            (.length(4), "4px"),
            (5, "5px"),
            (1.5, "1.5px"),
        ])
        func `a size is written in the unit it was built with`(size: W3C.CSS.Size, text: Swift.String) {
            #expect(size.description == text)
        }

        @Test(arguments: [
            (1.rem, "1rem"),
            (1.vh, "1vh"),
            (1.mm, "1mm"),
            (1.in, "1in"),
            (1.pt, "1pt"),
            (1.pc, "1pc"),
            (1.ex, "1ex"),
            (1.ch, "1ch"),
            (1.lh, "1lh"),
            (1.vmin, "1vmin"),
            (1.vmax, "1vmax"),
            (1.cap, "1cap"),
            (1.ic, "1ic"),
            (1.rlh, "1rlh"),
            (1.5.ic, "1.5ic"),
            (1.5.rlh, "1.5rlh"),
        ])
        func `a number names a length in its unit`(length: W3C.CSS.Length, text: Swift.String) {
            #expect(length.description == text)
        }

        @Test
        func `a length built from a calculation or a variable is written as one`() {
            let gap = W3C.CSS.Variable<W3C.CSS.Length>("gap")

            #expect(W3C.CSS.Size.calc(.sum(.length(2, .px), .length(1, .em))).description == "calc(2px + 1em)")
            #expect(W3C.CSS.Size.variable(gap, fallback: 1).description == "var(--gap, 1px)")
        }

        @Test
        func `a line style keyword reaches the value that takes one`() {
            let styles: [`Value Constructors Tests`.Stroke] = [
                .none, .hidden, .dotted, .dashed, .solid, .double, .groove, .ridge, .inset, .outset,
                .init(W3C.CSS.LineStyle.solid),
            ]

            #expect(
                styles.map(\.style.description) == [
                    "none", "hidden", "dotted", "dashed", "solid", "double", "groove", "ridge", "inset", "outset",
                    "solid",
                ]
            )
        }

        @Test
        func `the named shares are none, half and all`() {
            let shares: [`Value Constructors Tests`.Share] = [.zero, .half, .full, .init(W3C.CSS.Percentage(25)), 40.0.percentShare]

            #expect(shares.map(\.share.description) == ["0%", "50%", "100%", "25%", "40%"])
        }

        @Test
        func `an angle is written in the unit it was built with`() {
            #expect(W3C.CSS.Calculation.degrees(90).argument == "90deg")
            #expect(W3C.CSS.Calculation.radians(1).argument == "1rad")
            #expect(W3C.CSS.Calculation.gradians(100).argument == "100grad")
            #expect(W3C.CSS.Calculation.grad(50).argument == "50grad")
        }
    }
}

extension Double {
    fileprivate var percentShare: `Value Constructors Tests`.Share { .percent(self.percent) }
}
