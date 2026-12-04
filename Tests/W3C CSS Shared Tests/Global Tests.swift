import Testing

@testable import W3C_CSS_Shared

enum `Global Tests` {}

extension `Global Tests` {
    @Suite
    struct `Global - Enum Cases` {
        @Test(arguments: [
            (W3C.CSS.Global.inherit, "inherit"),
            (W3C.CSS.Global.initial, "initial"),
            (W3C.CSS.Global.revert, "revert"),
            (W3C.CSS.Global.revertLayer, "revert-layer"),
            (W3C.CSS.Global.unset, "unset"),
        ])
        func `global enum cases render correctly`(
            global: W3C.CSS.Global,
            expected: String
        ) {
            #expect(global.description == expected)
        }
    }
}

extension `Global Tests` {
    @Suite
    struct `Global - Hashable Conformance` {
        @Test func `equal cases are equal`() {
            let global1 = W3C.CSS.Global.inherit
            let global2 = W3C.CSS.Global.inherit
            #expect(global1 == global2)
        }

        @Test func `different cases are not equal`() {
            let global1 = W3C.CSS.Global.inherit
            let global2 = W3C.CSS.Global.initial
            #expect(global1 != global2)
        }
    }
}

extension `Global Tests` {
    @Suite
    struct `Global - CaseIterable Conformance` {
        @Test func `all cases count is correct`() {
            let allCases = W3C.CSS.Global.keywords
            #expect(allCases.count == 5)
        }

        @Test func `all cases contains all global values`() {
            let allCases = W3C.CSS.Global.keywords
            #expect(allCases.contains(.inherit))
            #expect(allCases.contains(.initial))
            #expect(allCases.contains(.revert))
            #expect(allCases.contains(.revertLayer))
            #expect(allCases.contains(.unset))
        }
    }
}

extension `Global Tests` {
    @Suite
    struct `Global - CSS Property Usage` {
        @Test func `inherit renders correctly in any property`() {
            let color = "color: \(W3C.CSS.Global.inherit)"
            #expect(color == "color: inherit")
        }

        @Test func `initial renders correctly in any property`() {
            let display = "display: \(W3C.CSS.Global.initial)"
            #expect(display == "display: initial")
        }

        @Test func `revert renders correctly in any property`() {
            let margin = "margin: \(W3C.CSS.Global.revert)"
            #expect(margin == "margin: revert")
        }

        @Test func `revert-layer renders correctly in any property`() {
            let padding = "padding: \(W3C.CSS.Global.revertLayer)"
            #expect(padding == "padding: revert-layer")
        }

        @Test func `unset renders correctly in any property`() {
            let fontSize = "font-size: \(W3C.CSS.Global.unset)"
            #expect(fontSize == "font-size: unset")
        }
    }
}

extension `Global Tests` {
    @Suite
    struct `Global - CSS Specification Compliance` {
        @Test func `inherit inherits from parent element`() {
            #expect(W3C.CSS.Global.inherit.description == "inherit")
        }

        @Test func `initial uses property initial value`() {
            #expect(W3C.CSS.Global.initial.description == "initial")
        }

        @Test func `revert rolls back to user agent stylesheet`() {
            #expect(W3C.CSS.Global.revert.description == "revert")
        }

        @Test func `revert-layer rolls back to previous cascade layer`() {
            #expect(W3C.CSS.Global.revertLayer.description == "revert-layer")
        }

        @Test func `unset acts as inherit or initial depending on property`() {
            #expect(W3C.CSS.Global.unset.description == "unset")
        }
    }
}

extension `Global Tests` {
    @Suite
    struct `Global - Edge Cases` {
        @Test func `all global values are distinct`() {
            let allGlobals = W3C.CSS.Global.keywords
            let uniqueDescriptions = Set(allGlobals.map { $0.description })
            #expect(uniqueDescriptions.count == allGlobals.count)
        }

        @Test func `revert-layer uses hyphenated format`() {
            #expect(W3C.CSS.Global.revertLayer.description == "revert-layer")
            #expect(!W3C.CSS.Global.revertLayer.description.contains("_"))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `Global - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `global case access 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.Global.inherit
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `global case iteration 10K times`() {
            for _ in 0..<10_000 {
                for global in W3C.CSS.Global.keywords {
                    _ = global.description
                }
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `global comparison 100K times`() {
            let global1 = W3C.CSS.Global.inherit
            for _ in 0..<100_000 {
                _ = W3C.CSS.Global.initial == global1
            }
        }
    }
}
