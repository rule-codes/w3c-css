import Testing
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Animations

enum `AnimationRangeEnd Tests` {}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(W3C.CSS.AnimationRangeEnd.normal.declaration.description == "animation-range-end:normal")
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Normal Value` {
        @Test func `renders normal value correctly`() {
            #expect(W3C.CSS.AnimationRangeEnd.normal.description == "normal")
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Named Range Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeEnd.namedRange(.cover), "cover"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.contain), "contain"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.entry), "entry"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.exit), "exit"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.entryCrossing), "entry-crossing"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.exitCrossing), "exit-crossing"),
        ])
        func `renders named range values correctly`(
            value: W3C.CSS.AnimationRangeEnd,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Percentage Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeEnd.percentage(75), "75%"),
            (W3C.CSS.AnimationRangeEnd.percentage(100), "100%"),
            (W3C.CSS.AnimationRangeEnd.percentage(50), "50%"),
            (W3C.CSS.AnimationRangeEnd.percentage(0), "0%"),
        ])
        func `renders percentage values correctly`(
            value: W3C.CSS.AnimationRangeEnd,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Named Range with Percentage` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeEnd.namedRange(.exit, 75), "exit 75%"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.contain, 90), "contain 90%"),
            (W3C.CSS.AnimationRangeEnd.namedRange(.cover, 100), "cover 100%"),
        ])
        func `renders named range with percentage values correctly`(
            value: W3C.CSS.AnimationRangeEnd,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeEnd.inherit, "inherit"),
            (W3C.CSS.AnimationRangeEnd.initial, "initial"),
            (W3C.CSS.AnimationRangeEnd.revert, "revert"),
            (W3C.CSS.AnimationRangeEnd.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationRangeEnd.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationRangeEnd,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationRangeEnd.property == "animation-range-end")
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Edge Cases` {
        @Test func `named ranges with hyphens render correctly`() {
            #expect(W3C.CSS.AnimationRangeEnd.namedRange(.entryCrossing).description == "entry-crossing")
            #expect(W3C.CSS.AnimationRangeEnd.namedRange(.exitCrossing).description == "exit-crossing")
        }

        @Test func `percentage values can be 0 or 100`() {
            #expect(W3C.CSS.AnimationRangeEnd.percentage(0).description == "0%")
            #expect(W3C.CSS.AnimationRangeEnd.percentage(100).description == "100%")
        }

        @Test func `fractional percentages render correctly`() {
            #expect(W3C.CSS.AnimationRangeEnd.percentage(75.5).description == "75.5%")
            #expect(W3C.CSS.AnimationRangeEnd.percentage(99.99).description == "99.99%")
        }

        @Test func `exit range is commonly used for end`() {
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit)
            #expect(end.description == "exit")
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-range-end: \(W3C.CSS.AnimationRangeEnd.namedRange(.exit))"
            #expect(css == "animation-range-end: exit")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationRangeEnd.percentage(100).declaration
            #expect(decl.description == "animation-range-end:100%")
        }

        @Test func `complex end value renders correctly`() {
            let css = "animation-range-end: \(W3C.CSS.AnimationRangeEnd.namedRange(.exit, 90))"
            #expect(css == "animation-range-end: exit 90%")
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Semantic Validation` {
        @Test func `normal represents default end`() {
            let end = W3C.CSS.AnimationRangeEnd.normal
            #expect(end.description == "normal")
        }

        @Test func `exit represents exit phase end`() {
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit)
            #expect(end.description == "exit")
        }

        @Test func `100 percent represents full completion`() {
            let end = W3C.CSS.AnimationRangeEnd.percentage(100)
            #expect(end.description == "100%")
        }

        @Test func `named range with percentage provides precise control`() {
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit, 75)
            #expect(end.description == "exit 75%")
        }
    }
}

extension `AnimationRangeEnd Tests` {
    @Suite
    struct `AnimationRangeEnd - Interaction with AnimationRangeStart` {
        @Test func `end follows start in animation timeline`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry)
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit)

            #expect(start.description == "entry")
            #expect(end.description == "exit")
        }

        @Test func `percentage-based start and end create bounded range`() {
            let start = W3C.CSS.AnimationRangeStart.percentage(25)
            let end = W3C.CSS.AnimationRangeEnd.percentage(75)

            #expect(start.description == "25%")
            #expect(end.description == "75%")
        }

        @Test func `named ranges can be combined with percentages`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry, 10)
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit, 90)

            #expect(start.description == "entry 10%")
            #expect(end.description == "exit 90%")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationRangeEnd - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationRangeEnd.percentage(W3C.CSS.Percentage(Double(i % 100)))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit)
            for _ in 0..<100_000 {
                _ = end.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `named range with percentage creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationRangeEnd.namedRange(.exit, W3C.CSS.Percentage(50 + Double(i % 50)))
            }
        }
    }
}
