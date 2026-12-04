import Testing
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Animations

enum `AnimationRange Tests` {}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(W3C.CSS.AnimationRange.normal.declaration.description == "animation-range:normal")
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Normal Value` {
        @Test(arguments: [
            (W3C.CSS.AnimationRange.normal, "normal"),
            (W3C.CSS.AnimationRange.single(.normal), "normal"),
        ])
        func `renders normal value correctly`(
            value: W3C.CSS.AnimationRange,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Named Range Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRange.namedRange(.cover), "cover"),
            (W3C.CSS.AnimationRange.namedRange(.contain), "contain"),
            (W3C.CSS.AnimationRange.namedRange(.entry), "entry"),
            (W3C.CSS.AnimationRange.namedRange(.exit), "exit"),
            (W3C.CSS.AnimationRange.namedRange(.entryCrossing), "entry-crossing"),
            (W3C.CSS.AnimationRange.namedRange(.exitCrossing), "exit-crossing"),
        ])
        func `renders named range values correctly`(
            value: W3C.CSS.AnimationRange,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Percentage Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRange.percentage(20), "20%"),
            (W3C.CSS.AnimationRange.single(.percentage(50)), "50%"),
            (W3C.CSS.AnimationRange.percentage(0), "0%"),
            (W3C.CSS.AnimationRange.percentage(100), "100%"),
        ])
        func `renders percentage values correctly`(
            value: W3C.CSS.AnimationRange,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Named Range with Percentage` {
        @Test(arguments: [
            (W3C.CSS.AnimationRange.single(.namedRange(.entry, 10)), "entry 10%"),
            (W3C.CSS.AnimationRange.single(.namedRange(.contain, 75)), "contain 75%"),
            (W3C.CSS.AnimationRange.single(.namedRange(.exit, 50)), "exit 50%"),
        ])
        func `renders named range with percentage values correctly`(
            value: W3C.CSS.AnimationRange,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Start-End Range` {
        @Test func `renders start-end with normal and named range`() {
            #expect(W3C.CSS.AnimationRange.startEnd(.normal, .namedRange(.exit)).description == "normal exit")
        }

        @Test func `renders start-end with named range and percentage`() {
            #expect(
                W3C.CSS.AnimationRange.startEnd(.namedRange(.entry), .percentage(50)).description == "entry 50%"
            )
        }

        @Test func `renders start-end with two named ranges with percentages`() {
            #expect(
                W3C.CSS.AnimationRange.startEnd(.namedRange(.entry, 10), .namedRange(.contain, 75)).description
                    == "entry 10% contain 75%"
            )
        }

        @Test func `renders start-end with percentages only`() {
            #expect(
                W3C.CSS.AnimationRange.startEnd(.percentage(25), .percentage(75)).description == "25% 75%"
            )
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRange.inherit, "inherit"),
            (W3C.CSS.AnimationRange.initial, "initial"),
            (W3C.CSS.AnimationRange.revert, "revert"),
            (W3C.CSS.AnimationRange.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationRange.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationRange,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationRange.property == "animation-range")
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Edge Cases` {
        @Test func `named ranges with hyphens render correctly`() {
            #expect(W3C.CSS.AnimationRange.namedRange(.entryCrossing).description == "entry-crossing")
            #expect(W3C.CSS.AnimationRange.namedRange(.exitCrossing).description == "exit-crossing")
        }

        @Test func `percentage values can be 0 or 100`() {
            #expect(W3C.CSS.AnimationRange.percentage(0).description == "0%")
            #expect(W3C.CSS.AnimationRange.percentage(100).description == "100%")
        }

        @Test func `fractional percentages render correctly`() {
            #expect(W3C.CSS.AnimationRange.percentage(25.5).description == "25.5%")
            #expect(W3C.CSS.AnimationRange.single(.percentage(33.33)).description == "33.33%")
        }

        @Test func `start-end can have same named range with different percentages`() {
            #expect(
                W3C.CSS.AnimationRange.startEnd(.namedRange(.entry, 10), .namedRange(.entry, 90)).description
                    == "entry 10% entry 90%"
            )
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-range: \(W3C.CSS.AnimationRange.namedRange(.cover))"
            #expect(css == "animation-range: cover")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationRange.normal.declaration
            #expect(decl.description == "animation-range:normal")
        }

        @Test func `complex range renders correctly`() {
            let css =
                "animation-range: \(W3C.CSS.AnimationRange.startEnd(.namedRange(.entry, 10), .namedRange(.exit, 90)))"
            #expect(css == "animation-range: entry 10% exit 90%")
        }
    }
}

extension `AnimationRange Tests` {
    @Suite
    struct `AnimationRange - Semantic Validation` {
        @Test func `cover represents full scroll range`() {
            let range = W3C.CSS.AnimationRange.namedRange(.cover)
            #expect(range.description == "cover")
        }

        @Test func `contain represents contained range`() {
            let range = W3C.CSS.AnimationRange.namedRange(.contain)
            #expect(range.description == "contain")
        }

        @Test func `entry represents entry phase`() {
            let range = W3C.CSS.AnimationRange.namedRange(.entry)
            #expect(range.description == "entry")
        }

        @Test func `exit represents exit phase`() {
            let range = W3C.CSS.AnimationRange.namedRange(.exit)
            #expect(range.description == "exit")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationRange - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationRange.percentage(W3C.CSS.Percentage(Double(i % 100)))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let range = W3C.CSS.AnimationRange.namedRange(.cover)
            for _ in 0..<100_000 {
                _ = range.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `complex range creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationRange.startEnd(
                    .namedRange(.entry, W3C.CSS.Percentage(Double(i % 50))),
                    .namedRange(.exit, W3C.CSS.Percentage(50 + Double(i % 50)))
                )
            }
        }
    }
}
