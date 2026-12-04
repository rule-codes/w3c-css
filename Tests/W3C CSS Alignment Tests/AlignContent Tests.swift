import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Alignment

enum `AlignContent Tests` {}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Property Protocol` {
        @Test func `align-content property name is correct`() {
            #expect(W3C.CSS.AlignContent.property == "align-content")
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Declaration Rendering` {
        @Test(arguments: [
            (W3C.CSS.AlignContent.normal, "align-content:normal"),
            (W3C.CSS.AlignContent.baseline, "align-content:baseline"),
            (W3C.CSS.AlignContent.spaceBetween, "align-content:space-between"),
            (W3C.CSS.AlignContent.center, "align-content:center"),
            (W3C.CSS.AlignContent.safe(.center), "align-content:safe center"),
        ])
        func `declaration renders correctly`(
            value: W3C.CSS.AlignContent,
            expected: String
        ) {
            #expect(value.declaration.description == expected)
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Normal Value` {
        @Test func `normal value renders correctly`() {
            #expect(W3C.CSS.AlignContent.normal.description == "normal")
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Baseline Positions` {
        @Test(arguments: [
            (W3C.CSS.AlignContent.baseline, "baseline"),
            (W3C.CSS.AlignContent.firstBaseline, "first baseline"),
            (W3C.CSS.AlignContent.lastBaseline, "last baseline"),
        ])
        func `baseline positions render correctly`(
            value: W3C.CSS.AlignContent,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Content Distribution` {
        @Test(arguments: [
            (W3C.CSS.AlignContent.spaceBetween, "space-between"),
            (W3C.CSS.AlignContent.spaceAround, "space-around"),
            (W3C.CSS.AlignContent.spaceEvenly, "space-evenly"),
            (W3C.CSS.AlignContent.stretch, "stretch"),
        ])
        func `content distribution values render correctly`(
            value: W3C.CSS.AlignContent,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Content Position` {
        @Test(arguments: [
            (W3C.CSS.AlignContent.start, "start"),
            (W3C.CSS.AlignContent.center, "center"),
            (W3C.CSS.AlignContent.end, "end"),
            (W3C.CSS.AlignContent.flexStart, "flex-start"),
            (W3C.CSS.AlignContent.flexEnd, "flex-end"),
        ])
        func `content position values render correctly`(
            value: W3C.CSS.AlignContent,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Overflow Position` {
        @Test(arguments: [
            (W3C.CSS.AlignContent.safe(.center), "safe center"),
            (W3C.CSS.AlignContent.unsafe(.start), "unsafe start"),
            (W3C.CSS.AlignContent.safe(.end), "safe end"),
            (W3C.CSS.AlignContent.unsafe(.flexStart), "unsafe flex-start"),
            (W3C.CSS.AlignContent.safe(.flexEnd), "safe flex-end"),
            (W3C.CSS.AlignContent.unsafe(.center), "unsafe center"),
        ])
        func `overflow position with content position renders correctly`(
            value: W3C.CSS.AlignContent,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AlignContent.inherit, "inherit"),
            (W3C.CSS.AlignContent.initial, "initial"),
            (W3C.CSS.AlignContent.revert, "revert"),
            (W3C.CSS.AlignContent.revertLayer, "revert-layer"),
            (W3C.CSS.AlignContent.unset, "unset"),
        ])
        func `global values render correctly`(
            value: W3C.CSS.AlignContent,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - Edge Cases` {
        @Test func `safe overflow with all content positions`() {
            let positions: [(W3C.CSS.AlignContent, String)] = [
                (.safe(.start), "safe start"),
                (.safe(.center), "safe center"),
                (.safe(.end), "safe end"),
                (.safe(.flexStart), "safe flex-start"),
                (.safe(.flexEnd), "safe flex-end"),
            ]

            for (value, expected) in positions {
                #expect(value.description == expected)
            }
        }

        @Test func `unsafe overflow with all content positions`() {
            let positions: [(W3C.CSS.AlignContent, String)] = [
                (.unsafe(.start), "unsafe start"),
                (.unsafe(.center), "unsafe center"),
                (.unsafe(.end), "unsafe end"),
                (.unsafe(.flexStart), "unsafe flex-start"),
                (.unsafe(.flexEnd), "unsafe flex-end"),
            ]

            for (value, expected) in positions {
                #expect(value.description == expected)
            }
        }
    }
}

extension `AlignContent Tests` {
    @Suite
    struct `AlignContent - CSS Property Usage` {
        @Test func `align-content renders correctly in flexbox context`() {
            let css = "align-content: \(W3C.CSS.AlignContent.spaceBetween)"
            #expect(css == "align-content: space-between")
        }

        @Test func `align-content renders correctly in grid context`() {
            let css = "align-content: \(W3C.CSS.AlignContent.center)"
            #expect(css == "align-content: center")
        }

        @Test func `align-content renders correctly with safe overflow`() {
            let css = "align-content: \(W3C.CSS.AlignContent.safe(.center))"
            #expect(css == "align-content: safe center")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AlignContent - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `align-content creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AlignContent.center
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `align-content description rendering 100K times`() {
            let value = W3C.CSS.AlignContent.safe(.center)
            for _ in 0..<100_000 {
                _ = value.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `align-content declaration rendering 100K times`() {
            let value = W3C.CSS.AlignContent.spaceBetween
            for _ in 0..<100_000 {
                _ = value.declaration.description
            }
        }
    }
}
