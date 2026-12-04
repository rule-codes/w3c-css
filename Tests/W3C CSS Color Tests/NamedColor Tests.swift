import Testing
public import W3C
public import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Color

enum `NamedColor Tests` {}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - Basic Colors` {
        @Test(arguments: [
            (W3C.CSS.NamedColor.red, "red"),
            (.blue, "blue"),
            (.green, "green"),
            (.black, "black"),
            (.white, "white"),
        ])
        func `basic named colors render correctly`(
            color: W3C.CSS.NamedColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - Extended Colors` {
        @Test(arguments: [
            (W3C.CSS.NamedColor.cornflowerblue, "cornflowerblue"),
            (.rebeccapurple, "rebeccapurple"),
            (.hotpink, "hotpink"),
            (.mediumseagreen, "mediumseagreen"),
        ])
        func `extended named colors render correctly`(
            color: W3C.CSS.NamedColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - Special Values` {
        @Test(arguments: [
            (W3C.CSS.NamedColor.transparent, "transparent"),
            (.currentColor, "currentColor"),
            (.current, "currentColor"),
        ])
        func `special color values render correctly`(
            color: W3C.CSS.NamedColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }

        @Test func `current and currentColor are equivalent`() {
            #expect(W3C.CSS.NamedColor.current == W3C.CSS.NamedColor.currentColor)
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - CaseIterable Conformance` {
        @Test func `all cases can be iterated`() {
            var count = 0
            for _ in W3C.CSS.NamedColor.allCases {
                count += 1
            }
            #expect(count > 100)
        }

        @Test(arguments: [
            W3C.CSS.NamedColor.red,
            .transparent,
            .rebeccapurple,
        ])
        func `specific colors are in all cases`(color: W3C.CSS.NamedColor) {
            #expect(W3C.CSS.NamedColor.allCases.contains(color))
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - Hashable Conformance` {
        @Test func `equal named colors are equal`() {
            let red1 = W3C.CSS.NamedColor.red
            let red2 = W3C.CSS.NamedColor.red
            #expect(red1 == red2)
        }

        @Test func `different named colors are not equal`() {
            let red = W3C.CSS.NamedColor.red
            let blue = W3C.CSS.NamedColor.blue
            #expect(red != blue)
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - Raw Value` {
        @Test func `description matches raw value for all cases`() {
            for color in W3C.CSS.NamedColor.allCases {
                #expect(color.description == color.rawValue)
            }
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - CSS Context Usage` {
        @Test(arguments: [
            (W3C.CSS.NamedColor.blue, "color: blue"),
            (.transparent, "background-color: transparent"),
            (.currentColor, "border-color: currentColor"),
        ])
        func `named color is used correctly in CSS properties`(
            color: W3C.CSS.NamedColor,
            expected: String
        ) {
            let property = expected.split(separator: ":")[0]
            let result = "\(property): \(color)"
            #expect(result == expected)
        }
    }
}

extension `NamedColor Tests` {
    @Suite
    struct `NamedColor - Edge Cases` {
        @Test func `transparent color value`() {
            #expect(W3C.CSS.NamedColor.transparent.description == "transparent")
        }

        @Test func `currentColor preserves capitalization`() {
            #expect(W3C.CSS.NamedColor.currentColor.description == "currentColor")
        }

        @Test func `all cases are unique`() {
            let allCases = W3C.CSS.NamedColor.allCases
            let uniqueCases = Set(allCases)
            #expect(allCases.count == uniqueCases.count)
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `NamedColor - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `named color description access 100K times`() {
            (0..<100_000).forEach { i in
                let color = W3C.CSS.NamedColor.allCases[i % W3C.CSS.NamedColor.allCases.count]
                _ = color.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `named color comparison 100K times`() {
            let color1 = W3C.CSS.NamedColor.red
            let color2 = W3C.CSS.NamedColor.blue
            for _ in 0..<100_000 {
                _ = color1 == color2
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `iterate over all cases 1000 times`() {
            for _ in 0..<1000 {
                for _ in W3C.CSS.NamedColor.allCases {

                }
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `raw value access 100K times`() {
            (0..<100_000).forEach { i in
                let color = W3C.CSS.NamedColor.allCases[i % W3C.CSS.NamedColor.allCases.count]
                _ = color.rawValue
            }
        }
    }
}
