import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Text

enum `TextEdge Tests` {}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - Single Values` {
        @Test(arguments: [
            (W3C.CSS.TextEdge.text, "text"),
            (.ideographic, "ideographic"),
            (.ideographicInk, "ideographic-ink"),
        ])
        func `single value text edge renders correctly`(edge: W3C.CSS.TextEdge, expected: String) {
            #expect(edge.description == expected)
        }

        @Test func `single value factory method works correctly`() {
            let textEdge = W3C.CSS.TextEdge.single(.text)
            #expect(textEdge.description == "text")

            let ideographicEdge = W3C.CSS.TextEdge.single(.ideographic)
            #expect(ideographicEdge.description == "ideographic")
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - Paired Values` {
        @Test(arguments: [
            (W3C.CSS.TextEdge.capAlphabetic, "cap alphabetic"),
            (.exAlphabetic, "ex alphabetic"),
        ])
        func `predefined paired values render correctly`(edge: W3C.CSS.TextEdge, expected: String) {
            #expect(edge.description == expected)
        }

        @Test func `pair factory method works correctly`() {
            let textAlphabetic = W3C.CSS.TextEdge.pair(.text, .alphabetic)
            #expect(textAlphabetic.description == "text alphabetic")

            let ideographicPair = W3C.CSS.TextEdge.pair(.ideographic, .ideographicInk)
            #expect(ideographicPair.description == "ideographic ideographic-ink")
        }

        @Test(arguments: [
            (W3C.CSS.TextEdge.OverValue.cap, W3C.CSS.TextEdge.UnderValue.alphabetic, "cap alphabetic"),
            (.ex, .alphabetic, "ex alphabetic"),
            (.text, .text, "text text"),
            (.ideographic, .ideographic, "ideographic ideographic"),
        ])
        func `various pair combinations render correctly`(
            over: W3C.CSS.TextEdge.OverValue,
            under: W3C.CSS.TextEdge.UnderValue,
            expected: String
        ) {
            let edge = W3C.CSS.TextEdge.pair(over, under)
            #expect(edge.description == expected)
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - Value Enum` {
        @Test func `Value enum conforms to CaseIterable`() {
            let allCases = W3C.CSS.TextEdge.Value.allCases
            #expect(allCases.count == 3)
            #expect(allCases.contains(.text))
            #expect(allCases.contains(.ideographic))
            #expect(allCases.contains(.ideographicInk))
        }

        @Test(arguments: [
            (W3C.CSS.TextEdge.Value.text, "text"),
            (.ideographic, "ideographic"),
            (.ideographicInk, "ideographic-ink"),
        ])
        func `Value enum raw values are correct`(value: W3C.CSS.TextEdge.Value, expected: String) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - OverValue Enum` {
        @Test func `OverValue enum conforms to CaseIterable`() {
            let allCases = W3C.CSS.TextEdge.OverValue.allCases
            #expect(allCases.count == 5)
            #expect(allCases.contains(.text))
            #expect(allCases.contains(.ideographic))
            #expect(allCases.contains(.ideographicInk))
            #expect(allCases.contains(.cap))
            #expect(allCases.contains(.ex))
        }

        @Test(arguments: [
            (W3C.CSS.TextEdge.OverValue.text, "text"),
            (.ideographic, "ideographic"),
            (.ideographicInk, "ideographic-ink"),
            (.cap, "cap"),
            (.ex, "ex"),
        ])
        func `OverValue enum raw values are correct`(value: W3C.CSS.TextEdge.OverValue, expected: String) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - UnderValue Enum` {
        @Test func `UnderValue enum conforms to CaseIterable`() {
            let allCases = W3C.CSS.TextEdge.UnderValue.allCases
            #expect(allCases.count == 4)
            #expect(allCases.contains(.text))
            #expect(allCases.contains(.ideographic))
            #expect(allCases.contains(.ideographicInk))
            #expect(allCases.contains(.alphabetic))
        }

        @Test(arguments: [
            (W3C.CSS.TextEdge.UnderValue.text, "text"),
            (.ideographic, "ideographic"),
            (.ideographicInk, "ideographic-ink"),
            (.alphabetic, "alphabetic"),
        ])
        func `UnderValue enum raw values are correct`(value: W3C.CSS.TextEdge.UnderValue, expected: String) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - Hashable Conformance` {
        @Test func `equal single value text edges are equal`() {
            let text1 = W3C.CSS.TextEdge.text
            let text2 = W3C.CSS.TextEdge.single(.text)
            #expect(text1 == text2)
        }

        @Test func `different single value text edges are not equal`() {
            let text = W3C.CSS.TextEdge.text
            let ideographic = W3C.CSS.TextEdge.ideographic
            #expect(text != ideographic)
        }

        @Test func `equal paired value text edges are equal`() {
            let pair1 = W3C.CSS.TextEdge.capAlphabetic
            let pair2 = W3C.CSS.TextEdge.pair(.cap, .alphabetic)
            #expect(pair1 == pair2)
        }

        @Test func `different paired value text edges are not equal`() {
            let capAlphabetic = W3C.CSS.TextEdge.capAlphabetic
            let exAlphabetic = W3C.CSS.TextEdge.exAlphabetic
            #expect(capAlphabetic != exAlphabetic)
        }

        @Test func `single and paired text edges are not equal`() {
            let singleText = W3C.CSS.TextEdge.text
            let pairText = W3C.CSS.TextEdge.capAlphabetic
            #expect(singleText != pairText)
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - CSS Specification` {
        @Test func `text value represents text edge`() {

            #expect(W3C.CSS.TextEdge.text.description == "text")
        }

        @Test func `ideographic value represents ideographic baseline`() {

            #expect(W3C.CSS.TextEdge.ideographic.description == "ideographic")
        }

        @Test func `ideographic-ink represents ink bounds`() {

            #expect(W3C.CSS.TextEdge.ideographicInk.description == "ideographic-ink")
        }

        @Test func `cap represents capital letter height`() {

            let capEdge = W3C.CSS.TextEdge.pair(.cap, .alphabetic)
            #expect(capEdge.description.contains("cap"))
        }

        @Test func `ex represents x-height`() {

            let exEdge = W3C.CSS.TextEdge.pair(.ex, .alphabetic)
            #expect(exEdge.description.contains("ex"))
        }

        @Test func `alphabetic represents alphabetic baseline`() {

            let alphabeticEdge = W3C.CSS.TextEdge.pair(.cap, .alphabetic)
            #expect(alphabeticEdge.description.contains("alphabetic"))
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - CSS Property Usage` {
        @Test func `text edge in text-box-trim property`() {
            let textBoxTrim = "text-box-trim: \(W3C.CSS.TextEdge.text)"
            #expect(textBoxTrim == "text-box-trim: text")
        }

        @Test func `paired text edge in text-box-edge property`() {
            let textBoxEdge = "text-box-edge: \(W3C.CSS.TextEdge.capAlphabetic)"
            #expect(textBoxEdge == "text-box-edge: cap alphabetic")
        }

        @Test(arguments: [
            (W3C.CSS.TextEdge.text, "text-box-edge: text"),
            (.capAlphabetic, "text-box-edge: cap alphabetic"),
            (.exAlphabetic, "text-box-edge: ex alphabetic"),
        ])
        func `various text edges render correctly in properties`(edge: W3C.CSS.TextEdge, expected: String) {
            let property = "text-box-edge: \(edge)"
            #expect(property == expected)
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - Edge Cases` {
        @Test func `same value used for both over and under`() {
            let textText = W3C.CSS.TextEdge.pair(.text, .text)
            #expect(textText.description == "text text")

            let ideographicIdeographic = W3C.CSS.TextEdge.pair(.ideographic, .ideographic)
            #expect(ideographicIdeographic.description == "ideographic ideographic")
        }

        @Test func `all OverValue cases can pair with all UnderValue cases`() {

            for over in W3C.CSS.TextEdge.OverValue.allCases {
                for under in W3C.CSS.TextEdge.UnderValue.allCases {
                    let edge = W3C.CSS.TextEdge.pair(over, under)
                    #expect(edge.description.contains(over.rawValue))
                    #expect(edge.description.contains(under.rawValue))
                }
            }
        }

        @Test func `hyphenated values are preserved`() {
            let ideographicInk = W3C.CSS.TextEdge.ideographicInk
            #expect(ideographicInk.description == "ideographic-ink")

            let pairWithInk = W3C.CSS.TextEdge.pair(.ideographicInk, .ideographicInk)
            #expect(pairWithInk.description == "ideographic-ink ideographic-ink")
        }
    }
}

extension `TextEdge Tests` {
    @Suite
    struct `TextEdge - Value Set Relationships` {
        @Test func `OverValue is superset of Value`() {

            let valueSet = Set(W3C.CSS.TextEdge.Value.allCases.map { $0.rawValue })
            let overValueSet = Set(W3C.CSS.TextEdge.OverValue.allCases.map { $0.rawValue })

            for value in valueSet {
                #expect(overValueSet.contains(value))
            }
        }

        @Test func `UnderValue is superset of Value`() {

            let valueSet = Set(W3C.CSS.TextEdge.Value.allCases.map { $0.rawValue })
            let underValueSet = Set(W3C.CSS.TextEdge.UnderValue.allCases.map { $0.rawValue })

            for value in valueSet {
                #expect(underValueSet.contains(value))
            }
        }

        @Test func `cap and ex are only in OverValue`() {
            let underValueSet = Set(W3C.CSS.TextEdge.UnderValue.allCases.map { $0.rawValue })
            #expect(!underValueSet.contains("cap"))
            #expect(!underValueSet.contains("ex"))
        }

        @Test func `alphabetic is only in UnderValue`() {
            let overValueSet = Set(W3C.CSS.TextEdge.OverValue.allCases.map { $0.rawValue })
            #expect(!overValueSet.contains("alphabetic"))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `TextEdge - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `text edge creation 100K times`() {
            (0..<100_000).forEach { i in
                if i % 2 == 0 {
                    _ = W3C.CSS.TextEdge.text
                } else {
                    _ = W3C.CSS.TextEdge.capAlphabetic
                }
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `text edge description generation 100K times`() {
            let edge = W3C.CSS.TextEdge.capAlphabetic
            for _ in 0..<100_000 {
                _ = edge.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `text edge pair creation 100K times`() {
            (0..<100_000).forEach { i in
                let over = W3C.CSS.TextEdge.OverValue.allCases[i % 5]
                let under = W3C.CSS.TextEdge.UnderValue.allCases[i % 4]
                _ = W3C.CSS.TextEdge.pair(over, under)
            }
        }
    }
}
