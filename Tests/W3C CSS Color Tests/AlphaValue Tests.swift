import Testing
public import W3C
public import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Color

enum `AlphaValue Tests` {}

extension `AlphaValue Tests` {
    @Suite
    struct `AlphaValue - Number Format` {
        @Test(arguments: [
            (0, "0"),
            (0.5, "0.5"),
            (1, "1"),
            (1.5, "1.5"),
            (-0.2, "-0.2"),
        ])
        func `number alpha values render correctly`(
            value: Double,
            expected: String
        ) {
            let alpha = W3C.CSS.AlphaValue.number(W3C.CSS.Number(value))
            #expect(alpha.description == expected)
        }
    }
}

extension `AlphaValue Tests` {
    @Suite
    struct `AlphaValue - Percentage Format` {
        @Test(arguments: [
            (0, "0%"),
            (50, "50%"),
            (100, "100%"),
            (33.33, "33.33%"),
            (120, "120%"),
            (-10, "-10%"),
        ])
        func `percentage alpha values render correctly`(
            value: Double,
            expected: String
        ) {
            let alpha = W3C.CSS.AlphaValue.percentage(W3C.CSS.Percentage(value))
            #expect(alpha.description == expected)
        }
    }
}

extension `AlphaValue Tests` {
    @Suite
    struct `AlphaValue - Integer Literal Conversion` {
        @Test(arguments: [
            (0, 0.0),
            (1, 1.0),
        ])
        func `integer literal conversion works correctly`(
            literal: Int,
            expectedValue: Double
        ) {
            let transparent: W3C.CSS.AlphaValue = 0
            let opaque: W3C.CSS.AlphaValue = 1

            let alpha = literal == 0 ? transparent : opaque

            if case .number(let value) = alpha {
                #expect(value == .literal(expectedValue))
            } else {
                #expect(Bool(false), "Expected .number case")
            }
        }

        @Test func `integer literal creates number case`() {
            let alpha: W3C.CSS.AlphaValue = 1
            if case .number = alpha {

            } else {
                #expect(Bool(false), "Expected .number case")
            }
        }
    }
}

extension `AlphaValue Tests` {
    @Suite
    struct `AlphaValue - Float Literal Conversion` {
        @Test(arguments: [
            (0.5, 0.5),
            (0.95, 0.95),
        ])
        func `float literal conversion works correctly`(
            literal: Double,
            expectedValue: Double
        ) {
            let alpha: W3C.CSS.AlphaValue = 0.5
            let almostOpaque: W3C.CSS.AlphaValue = 0.95

            let testAlpha = literal == 0.5 ? alpha : almostOpaque

            if case .number(let value) = testAlpha {
                #expect(value == .literal(expectedValue))
            } else {
                #expect(Bool(false), "Expected .number case")
            }
        }

        @Test func `float literal creates number case`() {
            let alpha: W3C.CSS.AlphaValue = 0.5
            if case .number = alpha {

            } else {
                #expect(Bool(false), "Expected .number case")
            }
        }
    }
}

extension `AlphaValue Tests` {
    @Suite
    struct `AlphaValue - Hashable Conformance` {
        @Test func `equal number values are equal`() {
            let number1 = W3C.CSS.AlphaValue.number(0.5)
            let number2 = W3C.CSS.AlphaValue.number(0.5)
            #expect(number1 == number2)
        }

        @Test func `different number values are not equal`() {
            let number1 = W3C.CSS.AlphaValue.number(0.5)
            let number3 = W3C.CSS.AlphaValue.number(0.7)
            #expect(number1 != number3)
        }

        @Test func `equal percentage values are equal`() {
            let percent1 = W3C.CSS.AlphaValue.percentage(50)
            let percent2 = W3C.CSS.AlphaValue.percentage(50)
            #expect(percent1 == percent2)
        }

        @Test func `different percentage values are not equal`() {
            let percent1 = W3C.CSS.AlphaValue.percentage(50)
            let percent3 = W3C.CSS.AlphaValue.percentage(70)
            #expect(percent1 != percent3)
        }

        @Test func `equivalent number and percentage are not equal`() {
            let number = W3C.CSS.AlphaValue.number(0.5)
            let percent = W3C.CSS.AlphaValue.percentage(50)
            #expect(number != percent)
        }
    }
}

extension `AlphaValue Tests` {
    @Suite
    struct `AlphaValue - Edge Cases` {
        @Test func `zero as number`() {
            let alpha = W3C.CSS.AlphaValue.number(0)
            #expect(alpha.description == "0")
        }

        @Test func `one as number`() {
            let alpha = W3C.CSS.AlphaValue.number(1)
            #expect(alpha.description == "1")
        }

        @Test func `zero as percentage`() {
            let alpha = W3C.CSS.AlphaValue.percentage(0)
            #expect(alpha.description == "0%")
        }

        @Test func `one hundred as percentage`() {
            let alpha = W3C.CSS.AlphaValue.percentage(100)
            #expect(alpha.description == "100%")
        }

        @Test func `values over 1 are not clamped in output`() {
            let alpha = W3C.CSS.AlphaValue.number(1.5)
            #expect(alpha.description == "1.5")
        }

        @Test func `negative values are not clamped in output`() {
            let alpha = W3C.CSS.AlphaValue.number(-0.2)
            #expect(alpha.description == "-0.2")
        }

        @Test func `percentages over 100 are not clamped in output`() {
            let alpha = W3C.CSS.AlphaValue.percentage(120)
            #expect(alpha.description == "120%")
        }

        @Test func `negative percentages are not clamped in output`() {
            let alpha = W3C.CSS.AlphaValue.percentage(-10)
            #expect(alpha.description == "-10%")
        }

        @Test func `very small number values`() {
            let alpha = W3C.CSS.AlphaValue.number(0.001)
            #expect(alpha.description == "0.001")
        }

        @Test func `very precise percentage values`() {
            let alpha = W3C.CSS.AlphaValue.percentage(33.333333)
            #expect(alpha.description == "33.333333%")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AlphaValue - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `alpha value creation with number 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 100) / 100.0
                _ = W3C.CSS.AlphaValue.number(W3C.CSS.Number(value))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `alpha value creation with percentage 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 100)
                _ = W3C.CSS.AlphaValue.percentage(W3C.CSS.Percentage(value))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `alpha value comparison 100K times`() {
            let alpha1 = W3C.CSS.AlphaValue.number(0.5)
            let alpha2 = W3C.CSS.AlphaValue.percentage(50)
            for _ in 0..<100_000 {
                _ = alpha1 == alpha2
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `alpha value description access 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 100) / 100.0
                let alpha = W3C.CSS.AlphaValue.number(W3C.CSS.Number(value))
                _ = alpha.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `alpha value literal conversion 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 100) / 100.0
                let alpha: W3C.CSS.AlphaValue = W3C.CSS.AlphaValue.number(W3C.CSS.Number(value))
                _ = alpha
            }
        }
    }
}
