import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Values

enum `LengthPercentage Tests` {}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Length Values` {
        @Test(arguments: [
            (W3C.CSS.Length.px(10), "10px"),
            (W3C.CSS.Length.em(1.5), "1.5em"),
            (W3C.CSS.Length.rem(2), "2rem"),
            (W3C.CSS.Length.vw(50), "50vw"),
            (W3C.CSS.Length.vh(100), "100vh"),
        ])
        func `length value renders correctly`(
            length: W3C.CSS.Length,
            expected: String
        ) {
            let lengthPercentage = W3C.CSS.LengthPercentage.length(length)
            #expect(lengthPercentage.description == expected)
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Percentage Values` {
        @Test(arguments: [
            (50, "50%"),
            (75, "75%"),
            (33.3, "33.3%"),
            (100, "100%"),
            (0, "0%"),
        ])
        func `percentage value renders correctly`(
            value: Double,
            expected: String
        ) {
            let percentage = W3C.CSS.LengthPercentage.percentage(W3C.CSS.Percentage(value))
            #expect(percentage.description == expected)
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Calc Expressions` {
        @Test func `a calculation renders as calc()`() {
            let full = W3C.CSS.Calculation.percentage(100)
            #expect(W3C.CSS.LengthPercentage.calculation(.difference(full, .length(20, .px))).description == "calc(100% - 20px)")
            #expect(W3C.CSS.LengthPercentage.calculation(.sum(.length(50, .vh), .length(2, .em))).description == "calc(50vh + 2em)")
            #expect(
                W3C.CSS.LengthPercentage.calculation(.maximum([.length(8, .px), .environment(.safeAreaInsetBottom, fallback: .length(0, .px))])).description
                    == "max(8px, env(safe-area-inset-bottom, 0px))"
            )
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Factory Methods` {
        @Test func `px factory method with double`() {
            let px = W3C.CSS.LengthPercentage.px(10.5)
            #expect(px.description == "10.5px")
        }

        @Test func `px factory method with int`() {
            let pxInt = W3C.CSS.LengthPercentage.px(20)
            #expect(pxInt.description == "20px")
        }

        @Test func `em factory method with double`() {
            let em = W3C.CSS.LengthPercentage.em(1.5)
            #expect(em.description == "1.5em")
        }

        @Test func `em factory method with int`() {
            let emInt = W3C.CSS.LengthPercentage.em(2)
            #expect(emInt.description == "2em")
        }

        @Test func `rem factory method with double`() {
            let rem = W3C.CSS.LengthPercentage.rem(2.5)
            #expect(rem.description == "2.5rem")
        }

        @Test func `rem factory method with int`() {
            let remInt = W3C.CSS.LengthPercentage.rem(3)
            #expect(remInt.description == "3rem")
        }

        @Test func `percentage factory method with int`() {
            let percent = W3C.CSS.LengthPercentage.percentage(50)
            #expect(percent.description == "50%")
        }

        @Test func `auto factory method`() {
            #expect(W3C.CSS.LengthPercentage.auto.description == "auto")
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Integer Literal` {
        @Test func `integer literal creates px length`() {
            let lengthPercentage: W3C.CSS.LengthPercentage = 10
            #expect(lengthPercentage.description == "10px")
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Float Literal` {
        @Test func `float literal creates px length`() {
            let lengthPercentage: W3C.CSS.LengthPercentage = 10.5
            #expect(lengthPercentage.description == "10.5px")
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Hashable Conformance` {
        @Test func `equal values are equal`() {
            #expect(W3C.CSS.LengthPercentage.px(10) == W3C.CSS.LengthPercentage.px(10))
            #expect(W3C.CSS.LengthPercentage.percentage(50) == W3C.CSS.LengthPercentage.percentage(50))
            #expect(W3C.CSS.LengthPercentage.calculation(.difference(.percentage(100), .length(20, .px))) == W3C.CSS.LengthPercentage.calculation(.difference(.percentage(100), .length(20, .px))))
        }

        @Test func `different values are not equal`() {
            #expect(W3C.CSS.LengthPercentage.px(10) != W3C.CSS.LengthPercentage.px(20))
            #expect(W3C.CSS.LengthPercentage.percentage(50) != W3C.CSS.LengthPercentage.percentage(75))
        }

        @Test func `different types are not equal`() {
            #expect(W3C.CSS.LengthPercentage.px(10) != W3C.CSS.LengthPercentage.percentage(10))
            #expect(W3C.CSS.LengthPercentage.calculation(.percentage(50)) != W3C.CSS.LengthPercentage.percentage(50))
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - CSS Property Usage` {
        @Test func `length renders correctly in width property`() {
            let width = "width: \(W3C.CSS.LengthPercentage.px(200))"
            #expect(width == "width: 200px")
        }

        @Test func `percentage renders correctly in height property`() {
            let height = "height: \(W3C.CSS.LengthPercentage.percentage(50))"
            #expect(height == "height: 50%")
        }

        @Test func `calc renders correctly in margin property`() {
            let margin = "margin: \(W3C.CSS.LengthPercentage.calculation(.difference(.percentage(100), .length(20, .px))))"
            #expect(margin == "margin: calc(100% - 20px)")
        }

        @Test func `rem renders correctly in font-size property`() {
            let fontSize = "font-size: \(W3C.CSS.LengthPercentage.rem(1.2))"
            #expect(fontSize == "font-size: 1.2rem")
        }
    }
}

extension `LengthPercentage Tests` {
    @Suite
    struct `LengthPercentage - Edge Cases` {
        @Test func `zero values render correctly`() {
            #expect(W3C.CSS.LengthPercentage.px(0).description == "0px")
            #expect(W3C.CSS.LengthPercentage.percentage(0).description == "0%")
        }

        @Test func `negative values render correctly`() {
            #expect(W3C.CSS.LengthPercentage.px(-10).description == "-10px")
            #expect(W3C.CSS.LengthPercentage.percentage(-25).description == "-25%")
        }

        @Test func `very small values preserve precision`() {
            #expect(W3C.CSS.LengthPercentage.px(0.001).description == "0.001px")
            #expect(W3C.CSS.LengthPercentage.percentage(0.1).description == "0.1%")
        }

        @Test func `very large values render correctly`() {
            #expect(W3C.CSS.LengthPercentage.px(999999).description == "999999px")
            #expect(W3C.CSS.LengthPercentage.percentage(1000).description == "1000%")
        }

        @Test func `decimal precision is maintained`() {
            #expect(W3C.CSS.LengthPercentage.px(10.123456).description == "10.123456px")
            #expect(W3C.CSS.LengthPercentage.percentage(33.333333).description == "33.333333%")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `LengthPercentage - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `length percentage creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.LengthPercentage.px(Double(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `percentage creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.LengthPercentage.percentage(.init(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `length percentage comparison 100K times`() {
            let lp1 = W3C.CSS.LengthPercentage.px(50)
            (0..<100_000).forEach { i in
                _ = W3C.CSS.LengthPercentage.px(Double(i)) == lp1
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `factory method 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.LengthPercentage.em(Double(i))
            }
        }
    }
}
