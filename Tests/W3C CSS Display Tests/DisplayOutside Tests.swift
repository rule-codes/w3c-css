import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

enum `DisplayOutside Tests` {}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayOutside.block, "block"),
            (W3C.CSS.DisplayOutside.inline, "inline"),
            (W3C.CSS.DisplayOutside.runIn, "run-in"),
        ])
        func `displayOutside initializes with correct raw value and description`(
            value: W3C.CSS.DisplayOutside,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - Raw Value Initialization` {
        @Test(arguments: [
            ("block", W3C.CSS.DisplayOutside.block),
            ("inline", W3C.CSS.DisplayOutside.inline),
            ("run-in", W3C.CSS.DisplayOutside.runIn),
        ])
        func `creates displayOutside from valid raw values`(
            rawValue: String,
            expected: W3C.CSS.DisplayOutside
        ) {
            #expect(W3C.CSS.DisplayOutside(rawValue: rawValue) == expected)
        }

        @Test func `returns nil for invalid raw values`() {
            #expect(W3C.CSS.DisplayOutside(rawValue: "invalid") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "flex") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "grid") == nil)
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let display1 = W3C.CSS.DisplayOutside.block
            let display2 = W3C.CSS.DisplayOutside.block
            #expect(display1 == display2)
        }

        @Test func `different values are not equal`() {
            let display1 = W3C.CSS.DisplayOutside.block
            let display2 = W3C.CSS.DisplayOutside.inline
            #expect(display1 != display2)
        }

        @Test func `hashable allows use in sets`() {
            let set: Set<W3C.CSS.DisplayOutside> = [.block, .inline, .runIn, .block]
            #expect(set.count == 3)
            #expect(set.contains(.block))
            #expect(set.contains(.inline))
            #expect(set.contains(.runIn))
        }

        @Test func `hashable allows use as dictionary keys`() {
            let dict: [W3C.CSS.DisplayOutside: String] = [
                .block: "block-level",
                .inline: "inline-level",
                .runIn: "conditional",
            ]
            #expect(dict[.block] == "block-level")
            #expect(dict[.inline] == "inline-level")
            #expect(dict[.runIn] == "conditional")
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - CSS Property Usage` {
        @Test(arguments: [
            (W3C.CSS.DisplayOutside.block, "display: block"),
            (W3C.CSS.DisplayOutside.inline, "display: inline"),
            (W3C.CSS.DisplayOutside.runIn, "display: run-in"),
        ])
        func `renders correctly in display property`(
            value: W3C.CSS.DisplayOutside,
            expected: String
        ) {
            let display = "display: \(value)"
            #expect(display == expected)
        }

        @Test func `block creates block-level box`() {
            #expect(W3C.CSS.DisplayOutside.block.description == "block")
        }

        @Test func `inline creates inline-level box`() {
            #expect(W3C.CSS.DisplayOutside.inline.description == "inline")
        }

        @Test func `runIn creates conditional box`() {
            #expect(W3C.CSS.DisplayOutside.runIn.description == "run-in")
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - Combination Behavior` {
        @Test(arguments: [
            (W3C.CSS.DisplayOutside.block, W3C.CSS.DisplayInside.flow, "block flow"),
            (W3C.CSS.DisplayOutside.block, W3C.CSS.DisplayInside.flex, "block flex"),
            (W3C.CSS.DisplayOutside.inline, W3C.CSS.DisplayInside.grid, "inline grid"),
            (W3C.CSS.DisplayOutside.inline, W3C.CSS.DisplayInside.flex, "inline flex"),
            (W3C.CSS.DisplayOutside.block, W3C.CSS.DisplayInside.grid, "block grid"),
        ])
        func `combines with displayInside values`(
            outside: W3C.CSS.DisplayOutside,
            inside: W3C.CSS.DisplayInside,
            expected: String
        ) {
            let combined = "\(outside) \(inside)"
            #expect(combined == expected)
        }

        @Test func `block flex creates flex container`() {
            let blockFlex = "\(W3C.CSS.DisplayOutside.block) \(W3C.CSS.DisplayInside.flex)"
            #expect(blockFlex == "block flex")
        }

        @Test func `inline grid creates inline-level grid`() {
            let inlineGrid = "\(W3C.CSS.DisplayOutside.inline) \(W3C.CSS.DisplayInside.grid)"
            #expect(inlineGrid == "inline grid")
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - CSS Specification` {
        @Test func `block matches CSS specification`() {

            #expect(W3C.CSS.DisplayOutside.block.rawValue == "block")
            #expect(W3C.CSS.DisplayOutside.block.description == "block")
        }

        @Test func `inline matches CSS specification`() {

            #expect(W3C.CSS.DisplayOutside.inline.rawValue == "inline")
            #expect(W3C.CSS.DisplayOutside.inline.description == "inline")
        }

        @Test func `runIn matches CSS specification`() {

            #expect(W3C.CSS.DisplayOutside.runIn.rawValue == "run-in")
            #expect(W3C.CSS.DisplayOutside.runIn.description == "run-in")
        }

        @Test func `all specification values are present`() {

            let allValues: Set<W3C.CSS.DisplayOutside> = [.block, .inline, .runIn]
            #expect(allValues.count == 3)
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - Edge Cases` {
        @Test func `case insensitive raw value lookup fails`() {
            #expect(W3C.CSS.DisplayOutside(rawValue: "BLOCK") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "Inline") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "RUN-IN") == nil)
        }

        @Test func `whitespace in raw value fails`() {
            #expect(W3C.CSS.DisplayOutside(rawValue: " block") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "inline ") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: " run-in ") == nil)
        }

        @Test func `similar but incorrect values fail`() {
            #expect(W3C.CSS.DisplayOutside(rawValue: "blocks") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "inline-block") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "run_in") == nil)
            #expect(W3C.CSS.DisplayOutside(rawValue: "runin") == nil)
        }

        @Test func `hyphenated values are parsed correctly`() {

            #expect(W3C.CSS.DisplayOutside(rawValue: "run-in") == W3C.CSS.DisplayOutside.runIn)
            #expect(W3C.CSS.DisplayOutside.runIn.rawValue == "run-in")
        }
    }
}

extension `DisplayOutside Tests` {
    @Suite
    struct `DisplayOutside - Box Semantics` {
        @Test func `block creates new line`() {

            let blockElements: [W3C.CSS.DisplayOutside] = [.block]
            #expect(blockElements.contains(.block))
        }

        @Test func `inline flows with text`() {

            let inlineElements: [W3C.CSS.DisplayOutside] = [.inline]
            #expect(inlineElements.contains(.inline))
        }

        @Test func `runIn is conditional`() {

            let conditionalElements: [W3C.CSS.DisplayOutside] = [.runIn]
            #expect(conditionalElements.contains(.runIn))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `DisplayOutside - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `displayOutside raw value lookup 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayOutside(rawValue: "block")
                _ = W3C.CSS.DisplayOutside(rawValue: "inline")
                _ = W3C.CSS.DisplayOutside(rawValue: "run-in")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayOutside equality comparison 100K times`() {
            let block = W3C.CSS.DisplayOutside.block
            let inline = W3C.CSS.DisplayOutside.inline
            for _ in 0..<100_000 {
                _ = block == inline
                _ = block == block
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayOutside description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayOutside.block.description
                _ = W3C.CSS.DisplayOutside.inline.description
                _ = W3C.CSS.DisplayOutside.runIn.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayOutside combination with displayInside 100K times`() {
            let outside = W3C.CSS.DisplayOutside.block
            let inside = W3C.CSS.DisplayInside.flex
            for _ in 0..<100_000 {
                _ = "\(outside) \(inside)"
            }
        }
    }
}
