import Testing
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Animations

enum `AnimationRangeStart Tests` {}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(
                W3C.CSS.AnimationRangeStart.normal.declaration.description == "animation-range-start:normal"
            )
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Normal Value` {
        @Test func `renders normal value correctly`() {
            #expect(W3C.CSS.AnimationRangeStart.normal.description == "normal")
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Named Range Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeStart.namedRange(.cover), "cover"),
            (W3C.CSS.AnimationRangeStart.namedRange(.contain), "contain"),
            (W3C.CSS.AnimationRangeStart.namedRange(.entry), "entry"),
            (W3C.CSS.AnimationRangeStart.namedRange(.exit), "exit"),
            (W3C.CSS.AnimationRangeStart.namedRange(.entryCrossing), "entry-crossing"),
            (W3C.CSS.AnimationRangeStart.namedRange(.exitCrossing), "exit-crossing"),
        ])
        func `renders named range values correctly`(
            value: W3C.CSS.AnimationRangeStart,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Percentage Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeStart.percentage(20), "20%"),
            (W3C.CSS.AnimationRangeStart.percentage(0), "0%"),
            (W3C.CSS.AnimationRangeStart.percentage(50), "50%"),
        ])
        func `renders percentage values correctly`(
            value: W3C.CSS.AnimationRangeStart,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Named Range with Percentage` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeStart.namedRange(.entry, 25), "entry 25%"),
            (W3C.CSS.AnimationRangeStart.namedRange(.contain, 10), "contain 10%"),
            (W3C.CSS.AnimationRangeStart.namedRange(.cover, 0), "cover 0%"),
        ])
        func `renders named range with percentage values correctly`(
            value: W3C.CSS.AnimationRangeStart,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationRangeStart.inherit, "inherit"),
            (W3C.CSS.AnimationRangeStart.initial, "initial"),
            (W3C.CSS.AnimationRangeStart.revert, "revert"),
            (W3C.CSS.AnimationRangeStart.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationRangeStart.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationRangeStart,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationRangeStart.property == "animation-range-start")
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - TimelineRangeName` {
        @Test func `TimelineRangeName provides expected cases`() {
            let allCases = W3C.CSS.TimelineRangeName.allCases
            #expect(allCases.contains(.cover))
            #expect(allCases.contains(.contain))
            #expect(allCases.contains(.entry))
            #expect(allCases.contains(.exit))
            #expect(allCases.contains(.entryCrossing))
            #expect(allCases.contains(.exitCrossing))
        }

        @Test(arguments: [
            (W3C.CSS.TimelineRangeName.cover, "cover"),
            (W3C.CSS.TimelineRangeName.contain, "contain"),
            (W3C.CSS.TimelineRangeName.entry, "entry"),
            (W3C.CSS.TimelineRangeName.exit, "exit"),
            (W3C.CSS.TimelineRangeName.entryCrossing, "entry-crossing"),
            (W3C.CSS.TimelineRangeName.exitCrossing, "exit-crossing"),
        ])
        func `TimelineRangeName has correct raw values`(
            name: W3C.CSS.TimelineRangeName,
            expected: String
        ) {
            #expect(name.rawValue == expected)
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Edge Cases` {
        @Test func `named ranges with hyphens render correctly`() {
            #expect(W3C.CSS.AnimationRangeStart.namedRange(.entryCrossing).description == "entry-crossing")
            #expect(W3C.CSS.AnimationRangeStart.namedRange(.exitCrossing).description == "exit-crossing")
        }

        @Test func `percentage values can be 0 or 100`() {
            #expect(W3C.CSS.AnimationRangeStart.percentage(0).description == "0%")
            #expect(W3C.CSS.AnimationRangeStart.percentage(100).description == "100%")
        }

        @Test func `fractional percentages render correctly`() {
            #expect(W3C.CSS.AnimationRangeStart.percentage(25.5).description == "25.5%")
            #expect(W3C.CSS.AnimationRangeStart.percentage(0.01).description == "0.01%")
        }

        @Test func `entry range is commonly used for start`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry)
            #expect(start.description == "entry")
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-range-start: \(W3C.CSS.AnimationRangeStart.namedRange(.entry))"
            #expect(css == "animation-range-start: entry")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationRangeStart.percentage(0).declaration
            #expect(decl.description == "animation-range-start:0%")
        }

        @Test func `complex start value renders correctly`() {
            let css = "animation-range-start: \(W3C.CSS.AnimationRangeStart.namedRange(.entry, 10))"
            #expect(css == "animation-range-start: entry 10%")
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Semantic Validation` {
        @Test func `normal represents default start`() {
            let start = W3C.CSS.AnimationRangeStart.normal
            #expect(start.description == "normal")
        }

        @Test func `entry represents entry phase start`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry)
            #expect(start.description == "entry")
        }

        @Test func `0 percent represents beginning`() {
            let start = W3C.CSS.AnimationRangeStart.percentage(0)
            #expect(start.description == "0%")
        }

        @Test func `named range with percentage provides precise control`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry, 25)
            #expect(start.description == "entry 25%")
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Interaction with AnimationRangeEnd` {
        @Test func `start precedes end in animation timeline`() {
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

        @Test func `start and end can use same named range`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.contain, 25)
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.contain, 75)

            #expect(start.description == "contain 25%")
            #expect(end.description == "contain 75%")
        }
    }
}

extension `AnimationRangeStart Tests` {
    @Suite
    struct `AnimationRangeStart - Complete Range Scenarios` {
        @Test func `cover range from start to end`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.cover, 0)
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.cover, 100)

            #expect(start.description == "cover 0%")
            #expect(end.description == "cover 100%")
        }

        @Test func `entry to exit transition`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry)
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.exit)

            #expect(start.description == "entry")
            #expect(end.description == "exit")
        }

        @Test func `partial contain range`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.contain, 20)
            let end = W3C.CSS.AnimationRangeEnd.namedRange(.contain, 80)

            #expect(start.description == "contain 20%")
            #expect(end.description == "contain 80%")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationRangeStart - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationRangeStart.percentage(W3C.CSS.Percentage(Double(i % 100)))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let start = W3C.CSS.AnimationRangeStart.namedRange(.entry)
            for _ in 0..<100_000 {
                _ = start.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `named range with percentage creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationRangeStart.namedRange(.entry, W3C.CSS.Percentage(Double(i % 50)))
            }
        }
    }
}
