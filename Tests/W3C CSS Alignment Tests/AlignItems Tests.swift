import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Alignment

enum `AlignItems Tests` {}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Property Protocol` {
        @Test func `align-items property name is correct`() {
            #expect(W3C.CSS.AlignItems.property == "align-items")
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Declaration Rendering` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.normal, "align-items:normal"),
            (W3C.CSS.AlignItems.stretch, "align-items:stretch"),
            (W3C.CSS.AlignItems.center, "align-items:center"),
            (W3C.CSS.AlignItems.baseline, "align-items:baseline"),
            (W3C.CSS.AlignItems.safe(.center), "align-items:safe center"),
        ])
        func `declaration renders correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.declaration.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Basic Values` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.normal, "normal"),
            (W3C.CSS.AlignItems.stretch, "stretch"),
            (W3C.CSS.AlignItems.anchorCenter, "anchor-center"),
        ])
        func `basic values render correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Baseline Positions` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.baseline, "baseline"),
            (W3C.CSS.AlignItems.firstBaseline, "first baseline"),
            (W3C.CSS.AlignItems.lastBaseline, "last baseline"),
            (W3C.CSS.AlignItems.baseline(.firstBaseline), "first baseline"),
            (W3C.CSS.AlignItems.baseline(.lastBaseline), "last baseline"),
        ])
        func `baseline positions render correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Self Position Values` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.center, "center"),
            (W3C.CSS.AlignItems.start, "start"),
            (W3C.CSS.AlignItems.end, "end"),
            (W3C.CSS.AlignItems.selfStart, "self-start"),
            (W3C.CSS.AlignItems.selfEnd, "self-end"),
            (W3C.CSS.AlignItems.flexStart, "flex-start"),
            (W3C.CSS.AlignItems.flexEnd, "flex-end"),
        ])
        func `self position values render correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Overflow Position with Safe` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.safe(.center), "safe center"),
            (W3C.CSS.AlignItems.safe(.end), "safe end"),
            (W3C.CSS.AlignItems.safe(.flexStart), "safe flex-start"),
            (W3C.CSS.AlignItems.safe(.selfStart), "safe self-start"),
            (W3C.CSS.AlignItems.safe(.selfEnd), "safe self-end"),
            (W3C.CSS.AlignItems.safe(.flexEnd), "safe flex-end"),
        ])
        func `safe overflow with self positions renders correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Overflow Position with Unsafe` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.unsafe(.start), "unsafe start"),
            (W3C.CSS.AlignItems.unsafe(.flexStart), "unsafe flex-start"),
            (W3C.CSS.AlignItems.unsafe(.selfStart), "unsafe self-start"),
            (W3C.CSS.AlignItems.unsafe(.selfEnd), "unsafe self-end"),
        ])
        func `unsafe overflow with self positions renders correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Overflow Position with Function Syntax` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.position(.safe, .center), "safe center"),
            (W3C.CSS.AlignItems.position(.unsafe, .end), "unsafe end"),
            (W3C.CSS.AlignItems.position(.safe, .flexStart), "safe flex-start"),
            (W3C.CSS.AlignItems.position(.unsafe, .selfStart), "unsafe self-start"),
        ])
        func `position function with overflow parameter renders correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AlignItems.inherit, "inherit"),
            (W3C.CSS.AlignItems.initial, "initial"),
            (W3C.CSS.AlignItems.revert, "revert"),
            (W3C.CSS.AlignItems.revertLayer, "revert-layer"),
            (W3C.CSS.AlignItems.unset, "unset"),
        ])
        func `global values render correctly`(
            value: W3C.CSS.AlignItems,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - Edge Cases` {
        @Test func `all self position values with safe overflow`() {
            let positions: [(W3C.CSS.AlignItems, String)] = [
                (.safe(.center), "safe center"),
                (.safe(.start), "safe start"),
                (.safe(.end), "safe end"),
                (.safe(.selfStart), "safe self-start"),
                (.safe(.selfEnd), "safe self-end"),
                (.safe(.flexStart), "safe flex-start"),
                (.safe(.flexEnd), "safe flex-end"),
            ]

            for (value, expected) in positions {
                #expect(value.description == expected)
            }
        }

        @Test func `all self position values with unsafe overflow`() {
            let positions: [(W3C.CSS.AlignItems, String)] = [
                (.unsafe(.center), "unsafe center"),
                (.unsafe(.start), "unsafe start"),
                (.unsafe(.end), "unsafe end"),
                (.unsafe(.selfStart), "unsafe self-start"),
                (.unsafe(.selfEnd), "unsafe self-end"),
                (.unsafe(.flexStart), "unsafe flex-start"),
                (.unsafe(.flexEnd), "unsafe flex-end"),
            ]

            for (value, expected) in positions {
                #expect(value.description == expected)
            }
        }

        @Test func `baseline with both first and last variants`() {
            #expect(W3C.CSS.AlignItems.baseline(.firstBaseline).description == "first baseline")
            #expect(W3C.CSS.AlignItems.baseline(.lastBaseline).description == "last baseline")
        }
    }
}

extension `AlignItems Tests` {
    @Suite
    struct `AlignItems - CSS Property Usage` {
        @Test func `align-items renders correctly in flexbox context`() {
            let css = "align-items: \(W3C.CSS.AlignItems.center)"
            #expect(css == "align-items: center")
        }

        @Test func `align-items renders correctly in grid context`() {
            let css = "align-items: \(W3C.CSS.AlignItems.start)"
            #expect(css == "align-items: start")
        }

        @Test func `align-items renders correctly with safe overflow`() {
            let css = "align-items: \(W3C.CSS.AlignItems.safe(.center))"
            #expect(css == "align-items: safe center")
        }

        @Test func `align-items renders correctly with anchor-center`() {
            let css = "align-items: \(W3C.CSS.AlignItems.anchorCenter)"
            #expect(css == "align-items: anchor-center")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AlignItems - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `align-items creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AlignItems.center
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `align-items description rendering 100K times`() {
            let value = W3C.CSS.AlignItems.safe(.center)
            for _ in 0..<100_000 {
                _ = value.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `align-items declaration rendering 100K times`() {
            let value: W3C.CSS.AlignItems = .baseline
            for _ in 0..<100_000 {
                _ = value.declaration.description
            }
        }
    }
}
