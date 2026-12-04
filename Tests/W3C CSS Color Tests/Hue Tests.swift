import Testing
public import W3C
public import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Color

enum `Hue Tests` {}

extension `Hue Tests` {
    @Suite
    struct `Hue - Number Format` {
        @Test(arguments: [
            (W3C.CSS.Number(120), "120"),
            (W3C.CSS.Number(240.5), "240.5"),
            (W3C.CSS.Number(0), "0"),
            (W3C.CSS.Number(360), "360"),
        ])
        func `hue with number renders correctly`(
            value: W3C.CSS.Number,
            expected: String
        ) {
            let hue = W3C.CSS.Hue.number(value)
            #expect(hue.description == expected)
        }
    }
}

extension `Hue Tests` {
    @Suite
    struct `Hue - Angle Format` {
        @Test(arguments: [
            (W3C.CSS.Angle.deg(120), "120deg"),
            (W3C.CSS.Angle.turn(0.5), "0.5turn"),
            (W3C.CSS.Angle.rad(3.14159), "3.14159rad"),
            (W3C.CSS.Angle.grad(100), "100grad"),
        ])
        func `hue with angle renders correctly`(
            angle: W3C.CSS.Angle,
            expected: String
        ) {
            let hue = W3C.CSS.Hue.angle(angle)
            #expect(hue.description == expected)
        }
    }
}

extension `Hue Tests` {
    @Suite
    struct `Hue - Normalization` {
        @Test(arguments: [
            (W3C.CSS.Hue.angle(.deg(120)), 120.0),
            (W3C.CSS.Hue.number(W3C.CSS.Number(240)), 240.0),
            (W3C.CSS.Hue.angle(.deg(0)), 0.0),
            (W3C.CSS.Hue.angle(.deg(360)), 0.0),
        ])
        func `basic hue normalization`(
            hue: W3C.CSS.Hue,
            expected: Double
        ) {
            #expect(hue.normalizedDegrees() == expected)
        }

        @Test(arguments: [
            (W3C.CSS.Hue.angle(.deg(420)), 60.0),
            (W3C.CSS.Hue.number(W3C.CSS.Number(540)), 180.0),
            (W3C.CSS.Hue.angle(.deg(720)), 0.0),
        ])
        func `hue over 360 wraps around`(
            hue: W3C.CSS.Hue,
            expected: Double
        ) {
            #expect(hue.normalizedDegrees() == expected)
        }

        @Test(arguments: [
            (W3C.CSS.Hue.angle(.deg(-120)), 240.0),
            (W3C.CSS.Hue.number(W3C.CSS.Number(-90)), 270.0),
            (W3C.CSS.Hue.angle(.deg(-360)), 0.0),
        ])
        func `negative hue wraps around`(
            hue: W3C.CSS.Hue,
            expected: Double
        ) {
            #expect(hue.normalizedDegrees() == expected)
        }
    }
}

extension `Hue Tests` {
    @Suite
    struct `Hue - Angle Unit Normalization` {
        @Test func `turn to degrees normalization`() {
            #expect(W3C.CSS.Hue.angle(.turn(0.25)).normalizedDegrees() == 90)
            #expect(W3C.CSS.Hue.angle(.turn(1.5)).normalizedDegrees() == 180)
        }

        @Test func `radian to degrees normalization`() {
            #expect(W3C.CSS.Hue.angle(.rad(.pi)).normalizedDegrees() == 180)
        }

        @Test func `grad to degrees normalization`() {
            #expect(W3C.CSS.Hue.angle(.grad(400)).normalizedDegrees() == 0)
        }
    }
}

extension `Hue Tests` {
    @Suite
    struct `Hue - Hashable Conformance` {
        @Test func `equal number hues are equal`() {
            #expect(W3C.CSS.Hue.number(W3C.CSS.Number(120)) == W3C.CSS.Hue.number(W3C.CSS.Number(120)))
        }

        @Test func `equal angle hues are equal`() {
            #expect(W3C.CSS.Hue.angle(.deg(240)) == W3C.CSS.Hue.angle(.deg(240)))
        }

        @Test func `different number values are not equal`() {
            #expect(W3C.CSS.Hue.number(W3C.CSS.Number(120)) != W3C.CSS.Hue.number(W3C.CSS.Number(180)))
        }

        @Test func `different angle values are not equal`() {
            #expect(W3C.CSS.Hue.angle(.deg(120)) != W3C.CSS.Hue.angle(.deg(240)))
        }

        @Test func `number and angle types are not equal`() {
            #expect(W3C.CSS.Hue.number(W3C.CSS.Number(120)) != W3C.CSS.Hue.angle(.deg(120)))
        }

        @Test func `different angle units are not equal`() {
            #expect(W3C.CSS.Hue.angle(.deg(180)) != W3C.CSS.Hue.angle(.turn(0.5)))
        }
    }
}

extension `Hue Tests` {
    @Suite
    struct `Hue - Color Function Usage` {
        @Test(arguments: [
            (W3C.CSS.Hue.angle(.deg(120)), "hsl(120deg, 100%, 50%)"),
            (W3C.CSS.Hue.angle(.turn(0.25)), "hwb(0.25turn 20% 0%)"),
            (W3C.CSS.Hue.number(W3C.CSS.Number(240)), "lch(50% 50 240)"),
        ])
        func `hue is used correctly in color function context`(
            hue: W3C.CSS.Hue,
            expected: String
        ) {
            let hslResult = "hsl(\(hue), 100%, 50%)"
            let hwbResult = "hwb(\(hue) 20% 0%)"
            let lchResult = "lch(50% 50 \(hue))"

            let results = [hslResult, hwbResult, lchResult]
            #expect(results.contains(expected))
        }
    }
}

extension `Hue Tests` {
    @Suite
    struct `Hue - Edge Cases` {
        @Test func `zero hue with number`() {
            #expect(W3C.CSS.Hue.number(W3C.CSS.Number(0)).description == "0")
        }

        @Test func `zero hue with degrees`() {
            #expect(W3C.CSS.Hue.angle(.deg(0)).description == "0deg")
        }

        @Test func `maximum standard hue`() {
            #expect(W3C.CSS.Hue.number(W3C.CSS.Number(360)).description == "360")
        }

        @Test func `very large hue value normalizes`() {
            let largeHue = W3C.CSS.Hue.number(W3C.CSS.Number(1080))
            #expect(largeHue.normalizedDegrees() == 0)
        }

        @Test func `very negative hue value normalizes`() {
            let negativeHue = W3C.CSS.Hue.angle(.deg(-720))
            #expect(negativeHue.normalizedDegrees() == 0)
        }

        @Test func `fractional degree values`() {
            #expect(W3C.CSS.Hue.angle(.deg(120.5)).description == "120.5deg")
        }

        @Test func `fractional number values`() {
            #expect(W3C.CSS.Hue.number(W3C.CSS.Number(240.75)).description == "240.75")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `Hue - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `hue creation with number 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 360)
                _ = W3C.CSS.Hue.number(W3C.CSS.Number(value))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `hue creation with degrees 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 360)
                _ = W3C.CSS.Hue.angle(.deg(value))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `hue normalization 100K times`() {
            let hue = W3C.CSS.Hue.angle(.deg(420))
            for _ in 0..<100_000 {
                _ = hue.normalizedDegrees()
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `hue comparison 100K times`() {
            let hue1 = W3C.CSS.Hue.number(W3C.CSS.Number(120))
            let hue2 = W3C.CSS.Hue.angle(.deg(240))
            for _ in 0..<100_000 {
                _ = hue1 == hue2
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `hue description access 100K times`() {
            (0..<100_000).forEach { i in
                let value = Double(i % 360)
                let hue = W3C.CSS.Hue.angle(.deg(value))
                _ = hue.description
            }
        }
    }
}
