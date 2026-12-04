import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Alignment

enum `AlignmentBaseline Tests` {}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Property Protocol` {
        @Test func `alignment-baseline property name is correct`() {
            #expect(W3C.CSS.AlignmentBaseline.property == "alignment-baseline")
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Declaration Rendering` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test(arguments: [
            (W3C.CSS.AlignmentBaseline.baseline, "alignment-baseline:baseline"),
            (W3C.CSS.AlignmentBaseline.textTop, "alignment-baseline:text-top"),
            (W3C.CSS.AlignmentBaseline.alphabetic, "alignment-baseline:alphabetic"),
            (W3C.CSS.AlignmentBaseline.middle, "alignment-baseline:middle"),
            (W3C.CSS.AlignmentBaseline.auto, "alignment-baseline:auto"),
        ])
        func `declaration renders correctly`(
            value: W3C.CSS.AlignmentBaseline,
            expected: String
        ) {
            #expect(value.declaration.description == expected)
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Baseline Value` {
        @Test func `baseline value renders correctly`() {
            #expect(W3C.CSS.AlignmentBaseline.baseline.description == "baseline")
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Text Edge Values` {
        @Test(arguments: [
            (W3C.CSS.AlignmentBaseline.textTop, "text-top"),
            (W3C.CSS.AlignmentBaseline.textBottom, "text-bottom"),
        ])
        func `text edge values render correctly`(
            value: W3C.CSS.AlignmentBaseline,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Main Alignment Values` {
        @Test(arguments: [
            (W3C.CSS.AlignmentBaseline.alphabetic, "alphabetic"),
            (W3C.CSS.AlignmentBaseline.central, "central"),
            (W3C.CSS.AlignmentBaseline.ideographic, "ideographic"),
            (W3C.CSS.AlignmentBaseline.mathematical, "mathematical"),
            (W3C.CSS.AlignmentBaseline.middle, "middle"),
        ])
        func `main alignment values render correctly`(
            value: W3C.CSS.AlignmentBaseline,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Deprecated Values` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test(arguments: [
            (W3C.CSS.AlignmentBaseline.auto, "auto"),
            (W3C.CSS.AlignmentBaseline.beforeEdge, "before-edge"),
            (W3C.CSS.AlignmentBaseline.afterEdge, "after-edge"),
            (W3C.CSS.AlignmentBaseline.hanging, "hanging"),
            (W3C.CSS.AlignmentBaseline.textBeforeEdge, "text-before-edge"),
            (W3C.CSS.AlignmentBaseline.textAfterEdge, "text-after-edge"),
        ])
        func `deprecated values render correctly`(
            value: W3C.CSS.AlignmentBaseline,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AlignmentBaseline.inherit, "inherit"),
            (W3C.CSS.AlignmentBaseline.initial, "initial"),
            (W3C.CSS.AlignmentBaseline.revert, "revert"),
            (W3C.CSS.AlignmentBaseline.revertLayer, "revert-layer"),
            (W3C.CSS.AlignmentBaseline.unset, "unset"),
        ])
        func `global values render correctly`(
            value: W3C.CSS.AlignmentBaseline,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Edge Cases` {
        @Test func `all text alignment values are distinct`() {
            let values = [
                W3C.CSS.AlignmentBaseline.alphabetic,
                W3C.CSS.AlignmentBaseline.central,
                W3C.CSS.AlignmentBaseline.ideographic,
                W3C.CSS.AlignmentBaseline.mathematical,
                W3C.CSS.AlignmentBaseline.middle,
            ]

            let descriptions = Set(values.map { $0.description })
            #expect(descriptions.count == values.count)
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `deprecated edge values are properly formatted`() {
            #expect(W3C.CSS.AlignmentBaseline.beforeEdge.description.contains("-"))
            #expect(W3C.CSS.AlignmentBaseline.afterEdge.description.contains("-"))
            #expect(W3C.CSS.AlignmentBaseline.textBeforeEdge.description.contains("-"))
            #expect(W3C.CSS.AlignmentBaseline.textAfterEdge.description.contains("-"))
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `text edge values use hyphenated format`() {
            #expect(W3C.CSS.AlignmentBaseline.textTop.description == "text-top")
            #expect(W3C.CSS.AlignmentBaseline.textBottom.description == "text-bottom")
            #expect(W3C.CSS.AlignmentBaseline.textBeforeEdge.description == "text-before-edge")
            #expect(W3C.CSS.AlignmentBaseline.textAfterEdge.description == "text-after-edge")
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - CSS Property Usage` {
        @Test func `alignment-baseline renders correctly in SVG context`() {
            let css = "alignment-baseline: \(W3C.CSS.AlignmentBaseline.middle)"
            #expect(css == "alignment-baseline: middle")
        }

        @Test func `alignment-baseline renders correctly with text-top`() {
            let css = "alignment-baseline: \(W3C.CSS.AlignmentBaseline.textTop)"
            #expect(css == "alignment-baseline: text-top")
        }

        @Test func `alignment-baseline renders correctly with alphabetic`() {
            let css = "alignment-baseline: \(W3C.CSS.AlignmentBaseline.alphabetic)"
            #expect(css == "alignment-baseline: alphabetic")
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `alignment-baseline renders correctly with deprecated values`() {
            let css = "alignment-baseline: \(W3C.CSS.AlignmentBaseline.hanging)"
            #expect(css == "alignment-baseline: hanging")
        }
    }
}

extension `AlignmentBaseline Tests` {
    @Suite
    struct `AlignmentBaseline - Value Categories` {
        @Test func `current values are baseline, text-top, and text-bottom`() {
            let currentValues = [
                W3C.CSS.AlignmentBaseline.baseline,
                W3C.CSS.AlignmentBaseline.textTop,
                W3C.CSS.AlignmentBaseline.textBottom,
            ]

            for value in currentValues {
                #expect(!value.description.isEmpty)
            }
        }

        @Test func `main alignment values include alphabetic and ideographic`() {
            let mainValues = [
                W3C.CSS.AlignmentBaseline.alphabetic,
                W3C.CSS.AlignmentBaseline.central,
                W3C.CSS.AlignmentBaseline.ideographic,
                W3C.CSS.AlignmentBaseline.mathematical,
                W3C.CSS.AlignmentBaseline.middle,
            ]

            for value in mainValues {
                #expect(!value.description.isEmpty)
            }
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `deprecated values include auto and edge values`() {
            let deprecatedValues = [
                W3C.CSS.AlignmentBaseline.auto,
                W3C.CSS.AlignmentBaseline.beforeEdge,
                W3C.CSS.AlignmentBaseline.afterEdge,
                W3C.CSS.AlignmentBaseline.hanging,
                W3C.CSS.AlignmentBaseline.textBeforeEdge,
                W3C.CSS.AlignmentBaseline.textAfterEdge,
            ]

            for value in deprecatedValues {
                #expect(!value.description.isEmpty)
            }
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AlignmentBaseline - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `alignment-baseline creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AlignmentBaseline.middle
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `alignment-baseline description rendering 100K times`() {
            let value = W3C.CSS.AlignmentBaseline.alphabetic
            for _ in 0..<100_000 {
                _ = value.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `alignment-baseline declaration rendering 100K times`() {
            let value = W3C.CSS.AlignmentBaseline.baseline
            for _ in 0..<100_000 {
                _ = value.declaration.description
            }
        }
    }
}
