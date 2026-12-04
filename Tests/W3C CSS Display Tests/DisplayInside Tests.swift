import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

enum `DisplayInside Tests` {}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayInside.flow, "flow"),
            (W3C.CSS.DisplayInside.flowRoot, "flow-root"),
            (W3C.CSS.DisplayInside.table, "table"),
            (W3C.CSS.DisplayInside.flex, "flex"),
            (W3C.CSS.DisplayInside.grid, "grid"),
            (W3C.CSS.DisplayInside.ruby, "ruby"),
        ])
        func `displayInside initializes with correct raw value and description`(
            value: W3C.CSS.DisplayInside,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - Raw Value Initialization` {
        @Test(arguments: [
            ("flow", W3C.CSS.DisplayInside.flow),
            ("flow-root", W3C.CSS.DisplayInside.flowRoot),
            ("table", W3C.CSS.DisplayInside.table),
            ("flex", W3C.CSS.DisplayInside.flex),
            ("grid", W3C.CSS.DisplayInside.grid),
            ("ruby", W3C.CSS.DisplayInside.ruby),
        ])
        func `creates displayInside from valid raw values`(
            rawValue: String,
            expected: W3C.CSS.DisplayInside
        ) {
            #expect(W3C.CSS.DisplayInside(rawValue: rawValue) == expected)
        }

        @Test func `returns nil for invalid raw values`() {
            #expect(W3C.CSS.DisplayInside(rawValue: "invalid") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "block") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "inline") == nil)
        }
    }
}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let display1 = W3C.CSS.DisplayInside.flex
            let display2 = W3C.CSS.DisplayInside.flex
            #expect(display1 == display2)
        }

        @Test func `different values are not equal`() {
            let display1 = W3C.CSS.DisplayInside.flex
            let display2 = W3C.CSS.DisplayInside.grid
            #expect(display1 != display2)
        }

        @Test func `hashable allows use in sets`() {
            let set: Set<W3C.CSS.DisplayInside> = [.flow, .flex, .grid, .flex]
            #expect(set.count == 3)
            #expect(set.contains(.flow))
            #expect(set.contains(.flex))
            #expect(set.contains(.grid))
        }

        @Test func `hashable allows use as dictionary keys`() {
            let dict: [W3C.CSS.DisplayInside: String] = [
                .flex: "flexbox",
                .grid: "css-grid",
                .table: "table-layout",
            ]
            #expect(dict[.flex] == "flexbox")
            #expect(dict[.grid] == "css-grid")
            #expect(dict[.table] == "table-layout")
        }
    }
}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - CSS Property Usage` {
        @Test(arguments: [
            (W3C.CSS.DisplayInside.flow, "display: flow"),
            (W3C.CSS.DisplayInside.flowRoot, "display: flow-root"),
            (W3C.CSS.DisplayInside.table, "display: table"),
            (W3C.CSS.DisplayInside.flex, "display: flex"),
            (W3C.CSS.DisplayInside.grid, "display: grid"),
            (W3C.CSS.DisplayInside.ruby, "display: ruby"),
        ])
        func `renders correctly in display property`(
            value: W3C.CSS.DisplayInside,
            expected: String
        ) {
            let display = "display: \(value)"
            #expect(display == expected)
        }

        @Test func `flow represents standard layout`() {
            #expect(W3C.CSS.DisplayInside.flow.description == "flow")
        }

        @Test func `flowRoot creates block formatting context`() {
            #expect(W3C.CSS.DisplayInside.flowRoot.description == "flow-root")
        }

        @Test func `modern layout methods are present`() {

            #expect(W3C.CSS.DisplayInside.flex.description == "flex")
            #expect(W3C.CSS.DisplayInside.grid.description == "grid")
        }
    }
}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - CSS Specification` {
        @Test func `flow matches CSS specification`() {

            #expect(W3C.CSS.DisplayInside.flow.rawValue == "flow")
            #expect(W3C.CSS.DisplayInside.flow.description == "flow")
        }

        @Test func `flowRoot matches CSS specification`() {

            #expect(W3C.CSS.DisplayInside.flowRoot.rawValue == "flow-root")
            #expect(W3C.CSS.DisplayInside.flowRoot.description == "flow-root")
        }

        @Test func `table matches CSS specification`() {

            #expect(W3C.CSS.DisplayInside.table.rawValue == "table")
            #expect(W3C.CSS.DisplayInside.table.description == "table")
        }

        @Test func `flex matches CSS specification`() {

            #expect(W3C.CSS.DisplayInside.flex.rawValue == "flex")
            #expect(W3C.CSS.DisplayInside.flex.description == "flex")
        }

        @Test func `grid matches CSS specification`() {

            #expect(W3C.CSS.DisplayInside.grid.rawValue == "grid")
            #expect(W3C.CSS.DisplayInside.grid.description == "grid")
        }

        @Test func `ruby matches CSS specification`() {

            #expect(W3C.CSS.DisplayInside.ruby.rawValue == "ruby")
            #expect(W3C.CSS.DisplayInside.ruby.description == "ruby")
        }

        @Test func `all specification values are present`() {

            let allValues: Set<W3C.CSS.DisplayInside> = [
                .flow, .flowRoot, .table, .flex, .grid, .ruby,
            ]
            #expect(allValues.count == 6)
        }
    }
}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - Edge Cases` {
        @Test func `case insensitive raw value lookup fails`() {
            #expect(W3C.CSS.DisplayInside(rawValue: "FLEX") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "Grid") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "FLOW-ROOT") == nil)
        }

        @Test func `whitespace in raw value fails`() {
            #expect(W3C.CSS.DisplayInside(rawValue: " flex") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "grid ") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: " flow ") == nil)
        }

        @Test func `similar but incorrect values fail`() {
            #expect(W3C.CSS.DisplayInside(rawValue: "flexbox") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "css-grid") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "flow_root") == nil)
            #expect(W3C.CSS.DisplayInside(rawValue: "flowroot") == nil)
        }

        @Test func `hyphenated values are parsed correctly`() {

            #expect(W3C.CSS.DisplayInside(rawValue: "flow-root") == W3C.CSS.DisplayInside.flowRoot)
            #expect(W3C.CSS.DisplayInside.flowRoot.rawValue == "flow-root")
        }
    }
}

extension `DisplayInside Tests` {
    @Suite
    struct `DisplayInside - Layout Categories` {
        @Test func `traditional flow layouts`() {
            let flowLayouts: [W3C.CSS.DisplayInside] = [.flow, .flowRoot]
            for layout in flowLayouts {
                #expect(layout.description.contains("flow"))
            }
        }

        @Test func `modern layout methods`() {
            let modernLayouts: [W3C.CSS.DisplayInside] = [.flex, .grid]
            #expect(modernLayouts.contains(.flex))
            #expect(modernLayouts.contains(.grid))
        }

        @Test func `specialized layout methods`() {
            let specialized: [W3C.CSS.DisplayInside] = [.table, .ruby]
            #expect(specialized.contains(.table))
            #expect(specialized.contains(.ruby))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `DisplayInside - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `displayInside raw value lookup 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayInside(rawValue: "flex")
                _ = W3C.CSS.DisplayInside(rawValue: "grid")
                _ = W3C.CSS.DisplayInside(rawValue: "flow-root")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayInside equality comparison 100K times`() {
            let flex = W3C.CSS.DisplayInside.flex
            let grid = W3C.CSS.DisplayInside.grid
            for _ in 0..<100_000 {
                _ = flex == grid
                _ = flex == flex
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayInside description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayInside.flex.description
                _ = W3C.CSS.DisplayInside.grid.description
                _ = W3C.CSS.DisplayInside.flowRoot.description
            }
        }
    }
}
