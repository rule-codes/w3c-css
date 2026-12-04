import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

enum `DisplayLegacy Tests` {}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayLegacy.inlineBlock, "inline-block"),
            (W3C.CSS.DisplayLegacy.inlineTable, "inline-table"),
            (W3C.CSS.DisplayLegacy.inlineFlex, "inline-flex"),
            (W3C.CSS.DisplayLegacy.inlineGrid, "inline-grid"),
        ])
        func `displayLegacy initializes with correct raw value and description`(
            value: W3C.CSS.DisplayLegacy,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Raw Value Initialization` {
        @Test(arguments: [
            ("inline-block", W3C.CSS.DisplayLegacy.inlineBlock),
            ("inline-table", W3C.CSS.DisplayLegacy.inlineTable),
            ("inline-flex", W3C.CSS.DisplayLegacy.inlineFlex),
            ("inline-grid", W3C.CSS.DisplayLegacy.inlineGrid),
        ])
        func `creates displayLegacy from valid raw values`(
            rawValue: String,
            expected: W3C.CSS.DisplayLegacy
        ) {
            #expect(W3C.CSS.DisplayLegacy(rawValue: rawValue) == expected)
        }

        @Test func `returns nil for invalid raw values`() {
            #expect(W3C.CSS.DisplayLegacy(rawValue: "invalid") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "block") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "flex") == nil)
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let display1 = W3C.CSS.DisplayLegacy.inlineBlock
            let display2 = W3C.CSS.DisplayLegacy.inlineBlock
            #expect(display1 == display2)
        }

        @Test func `different values are not equal`() {
            let display1 = W3C.CSS.DisplayLegacy.inlineBlock
            let display2 = W3C.CSS.DisplayLegacy.inlineFlex
            #expect(display1 != display2)
        }

        @Test func `hashable allows use in sets`() {
            let set: Set<W3C.CSS.DisplayLegacy> = [
                .inlineBlock, .inlineFlex, .inlineGrid, .inlineBlock,
            ]
            #expect(set.count == 3)
            #expect(set.contains(.inlineBlock))
            #expect(set.contains(.inlineFlex))
            #expect(set.contains(.inlineGrid))
        }

        @Test func `hashable allows use as dictionary keys`() {
            let dict: [W3C.CSS.DisplayLegacy: String] = [
                .inlineBlock: "inline block container",
                .inlineFlex: "inline flex container",
                .inlineGrid: "inline grid container",
            ]
            #expect(dict[.inlineBlock] == "inline block container")
            #expect(dict[.inlineFlex] == "inline flex container")
            #expect(dict[.inlineGrid] == "inline grid container")
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - CSS Property Usage` {
        @Test(arguments: [
            (W3C.CSS.DisplayLegacy.inlineBlock, "display: inline-block"),
            (W3C.CSS.DisplayLegacy.inlineTable, "display: inline-table"),
            (W3C.CSS.DisplayLegacy.inlineFlex, "display: inline-flex"),
            (W3C.CSS.DisplayLegacy.inlineGrid, "display: inline-grid"),
        ])
        func `renders correctly in display property`(
            value: W3C.CSS.DisplayLegacy,
            expected: String
        ) {
            let display = "display: \(value)"
            #expect(display == expected)
        }

        @Test func `inlineBlock creates inline-level block container`() {
            #expect(W3C.CSS.DisplayLegacy.inlineBlock.description == "inline-block")
        }

        @Test func `inlineFlex creates inline-level flex container`() {
            #expect(W3C.CSS.DisplayLegacy.inlineFlex.description == "inline-flex")
        }

        @Test func `inlineGrid creates inline-level grid container`() {
            #expect(W3C.CSS.DisplayLegacy.inlineGrid.description == "inline-grid")
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - CSS Specification` {
        @Test func `inlineBlock matches CSS specification`() {

            #expect(W3C.CSS.DisplayLegacy.inlineBlock.rawValue == "inline-block")
            #expect(W3C.CSS.DisplayLegacy.inlineBlock.description == "inline-block")
        }

        @Test func `inlineTable matches CSS specification`() {

            #expect(W3C.CSS.DisplayLegacy.inlineTable.rawValue == "inline-table")
            #expect(W3C.CSS.DisplayLegacy.inlineTable.description == "inline-table")
        }

        @Test func `inlineFlex matches CSS specification`() {

            #expect(W3C.CSS.DisplayLegacy.inlineFlex.rawValue == "inline-flex")
            #expect(W3C.CSS.DisplayLegacy.inlineFlex.description == "inline-flex")
        }

        @Test func `inlineGrid matches CSS specification`() {

            #expect(W3C.CSS.DisplayLegacy.inlineGrid.rawValue == "inline-grid")
            #expect(W3C.CSS.DisplayLegacy.inlineGrid.description == "inline-grid")
        }

        @Test func `all specification values are present`() {

            let allValues: Set<W3C.CSS.DisplayLegacy> = [
                .inlineBlock, .inlineTable, .inlineFlex, .inlineGrid,
            ]
            #expect(allValues.count == 4)
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Modern Equivalence` {
        @Test func `inlineBlock equivalent to inline flow-root`() {

            let legacy = W3C.CSS.DisplayLegacy.inlineBlock.description
            let modern = "\(W3C.CSS.DisplayOutside.inline) \(W3C.CSS.DisplayInside.flowRoot)"
            #expect(legacy == "inline-block")
            #expect(modern == "inline flow-root")
        }

        @Test func `inlineFlex equivalent to inline flex`() {

            let legacy = W3C.CSS.DisplayLegacy.inlineFlex.description
            let modern = "\(W3C.CSS.DisplayOutside.inline) \(W3C.CSS.DisplayInside.flex)"
            #expect(legacy == "inline-flex")
            #expect(modern == "inline flex")
        }

        @Test func `inlineGrid equivalent to inline grid`() {

            let legacy = W3C.CSS.DisplayLegacy.inlineGrid.description
            let modern = "\(W3C.CSS.DisplayOutside.inline) \(W3C.CSS.DisplayInside.grid)"
            #expect(legacy == "inline-grid")
            #expect(modern == "inline grid")
        }

        @Test func `inlineTable equivalent to inline table`() {

            let legacy = W3C.CSS.DisplayLegacy.inlineTable.description
            let modern = "\(W3C.CSS.DisplayOutside.inline) \(W3C.CSS.DisplayInside.table)"
            #expect(legacy == "inline-table")
            #expect(modern == "inline table")
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Edge Cases` {
        @Test func `case insensitive raw value lookup fails`() {
            #expect(W3C.CSS.DisplayLegacy(rawValue: "INLINE-BLOCK") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "Inline-Flex") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "INLINE-GRID") == nil)
        }

        @Test func `whitespace in raw value fails`() {
            #expect(W3C.CSS.DisplayLegacy(rawValue: " inline-block") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline-flex ") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: " inline-grid ") == nil)
        }

        @Test func `similar but incorrect values fail`() {
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inlineblock") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline_block") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline block") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline-flexbox") == nil)
        }

        @Test func `hyphenated values are parsed correctly`() {
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline-block") == W3C.CSS.DisplayLegacy.inlineBlock)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline-flex") == W3C.CSS.DisplayLegacy.inlineFlex)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "inline-grid") == W3C.CSS.DisplayLegacy.inlineGrid)
        }

        @Test func `non-inline variants fail`() {

            #expect(W3C.CSS.DisplayLegacy(rawValue: "block") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "flex") == nil)
            #expect(W3C.CSS.DisplayLegacy(rawValue: "grid") == nil)
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Layout Categories` {
        @Test func `all values are inline-level`() {
            let allValues: [W3C.CSS.DisplayLegacy] = [
                .inlineBlock, .inlineTable, .inlineFlex, .inlineGrid,
            ]
            for value in allValues {
                #expect(value.description.hasPrefix("inline-"))
            }
        }

        @Test func `traditional layout methods`() {
            let traditional: [W3C.CSS.DisplayLegacy] = [.inlineBlock, .inlineTable]
            #expect(traditional.contains(.inlineBlock))
            #expect(traditional.contains(.inlineTable))
        }

        @Test func `modern layout methods`() {
            let modern: [W3C.CSS.DisplayLegacy] = [.inlineFlex, .inlineGrid]
            #expect(modern.contains(.inlineFlex))
            #expect(modern.contains(.inlineGrid))
        }
    }
}

extension `DisplayLegacy Tests` {
    @Suite
    struct `DisplayLegacy - Backward Compatibility` {
        @Test func `widely supported legacy values`() {

            let widelySupported: [W3C.CSS.DisplayLegacy] = [
                .inlineBlock, .inlineTable, .inlineFlex, .inlineGrid,
            ]
            #expect(widelySupported.count == 4)
        }

        @Test func `legacy values remain valid CSS`() {

            for value in [W3C.CSS.DisplayLegacy.inlineBlock, .inlineTable, .inlineFlex, .inlineGrid] {
                #expect(!value.description.isEmpty)
            }
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `DisplayLegacy - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `displayLegacy raw value lookup 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayLegacy(rawValue: "inline-block")
                _ = W3C.CSS.DisplayLegacy(rawValue: "inline-flex")
                _ = W3C.CSS.DisplayLegacy(rawValue: "inline-grid")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayLegacy equality comparison 100K times`() {
            let inlineBlock = W3C.CSS.DisplayLegacy.inlineBlock
            let inlineFlex = W3C.CSS.DisplayLegacy.inlineFlex
            for _ in 0..<100_000 {
                _ = inlineBlock == inlineFlex
                _ = inlineBlock == inlineBlock
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayLegacy description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayLegacy.inlineBlock.description
                _ = W3C.CSS.DisplayLegacy.inlineFlex.description
                _ = W3C.CSS.DisplayLegacy.inlineGrid.description
            }
        }
    }
}
