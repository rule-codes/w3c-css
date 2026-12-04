import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

enum `DisplayListitem Tests` {}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayListitem.listItem, "list-item"),
            (W3C.CSS.DisplayListitem.blockFlowListItem, "block flow list-item"),
            (W3C.CSS.DisplayListitem.blockFlowRootListItem, "block flow-root list-item"),
            (W3C.CSS.DisplayListitem.inlineFlowListItem, "inline flow list-item"),
            (W3C.CSS.DisplayListitem.inlineFlowRootListItem, "inline flow-root list-item"),
        ])
        func `displayListitem initializes with correct raw value and description`(
            value: W3C.CSS.DisplayListitem,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Raw Value Initialization` {
        @Test(arguments: [
            ("list-item", W3C.CSS.DisplayListitem.listItem),
            ("block flow list-item", W3C.CSS.DisplayListitem.blockFlowListItem),
            ("block flow-root list-item", W3C.CSS.DisplayListitem.blockFlowRootListItem),
            ("inline flow list-item", W3C.CSS.DisplayListitem.inlineFlowListItem),
            ("inline flow-root list-item", W3C.CSS.DisplayListitem.inlineFlowRootListItem),
        ])
        func `creates displayListitem from valid raw values`(
            rawValue: String,
            expected: W3C.CSS.DisplayListitem
        ) {
            #expect(W3C.CSS.DisplayListitem(rawValue: rawValue) == expected)
        }

        @Test func `returns nil for invalid raw values`() {
            #expect(W3C.CSS.DisplayListitem(rawValue: "invalid") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "list") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "block") == nil)
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let display1 = W3C.CSS.DisplayListitem.listItem
            let display2 = W3C.CSS.DisplayListitem.listItem
            #expect(display1 == display2)
        }

        @Test func `different values are not equal`() {
            let display1 = W3C.CSS.DisplayListitem.listItem
            let display2 = W3C.CSS.DisplayListitem.blockFlowListItem
            #expect(display1 != display2)
        }

        @Test func `hashable allows use in sets`() {
            let set: Set<W3C.CSS.DisplayListitem> = [
                .listItem, .blockFlowListItem, .inlineFlowListItem, .listItem,
            ]
            #expect(set.count == 3)
            #expect(set.contains(.listItem))
            #expect(set.contains(.blockFlowListItem))
            #expect(set.contains(.inlineFlowListItem))
        }

        @Test func `hashable allows use as dictionary keys`() {
            let dict: [W3C.CSS.DisplayListitem: String] = [
                .listItem: "simple",
                .blockFlowListItem: "block-level",
                .inlineFlowListItem: "inline-level",
            ]
            #expect(dict[.listItem] == "simple")
            #expect(dict[.blockFlowListItem] == "block-level")
            #expect(dict[.inlineFlowListItem] == "inline-level")
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - CSS Property Usage` {
        @Test(arguments: [
            (W3C.CSS.DisplayListitem.listItem, "display: list-item"),
            (W3C.CSS.DisplayListitem.blockFlowListItem, "display: block flow list-item"),
            (W3C.CSS.DisplayListitem.blockFlowRootListItem, "display: block flow-root list-item"),
            (W3C.CSS.DisplayListitem.inlineFlowListItem, "display: inline flow list-item"),
            (W3C.CSS.DisplayListitem.inlineFlowRootListItem, "display: inline flow-root list-item"),
        ])
        func `renders correctly in display property`(
            value: W3C.CSS.DisplayListitem,
            expected: String
        ) {
            let display = "display: \(value)"
            #expect(display == expected)
        }

        @Test func `listItem creates simple list item`() {
            #expect(W3C.CSS.DisplayListitem.listItem.description == "list-item")
        }

        @Test func `blockFlowListItem creates block-level list item`() {
            #expect(W3C.CSS.DisplayListitem.blockFlowListItem.description == "block flow list-item")
        }

        @Test func `inlineFlowListItem creates inline-level list item`() {
            #expect(W3C.CSS.DisplayListitem.inlineFlowListItem.description == "inline flow list-item")
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Factory Creation` {
        @Test(arguments: [
            (W3C.CSS.DisplayOutside.block, W3C.CSS.DisplayInside.flow, W3C.CSS.DisplayListitem.blockFlowListItem),
            (W3C.CSS.DisplayOutside.block, W3C.CSS.DisplayInside.flowRoot, W3C.CSS.DisplayListitem.blockFlowRootListItem),
            (W3C.CSS.DisplayOutside.inline, W3C.CSS.DisplayInside.flow, W3C.CSS.DisplayListitem.inlineFlowListItem),
            (W3C.CSS.DisplayOutside.inline, W3C.CSS.DisplayInside.flowRoot, W3C.CSS.DisplayListitem.inlineFlowRootListItem),
        ])
        func `factory creates correct combinations`(
            outer: W3C.CSS.DisplayOutside,
            inner: W3C.CSS.DisplayInside,
            expected: W3C.CSS.DisplayListitem
        ) {
            let result = W3C.CSS.DisplayListitemFactory.create(outer: outer, inner: inner)
            #expect(result == expected)
        }

        @Test func `block flow factory creates correct value`() {
            let blockFlow = W3C.CSS.DisplayListitemFactory.create(outer: .block, inner: .flow)
            #expect(blockFlow == W3C.CSS.DisplayListitem.blockFlowListItem)
            #expect(blockFlow.description == "block flow list-item")
        }

        @Test func `block flowRoot factory creates correct value`() {
            let blockFlowRoot = W3C.CSS.DisplayListitemFactory.create(outer: .block, inner: .flowRoot)
            #expect(blockFlowRoot == W3C.CSS.DisplayListitem.blockFlowRootListItem)
            #expect(blockFlowRoot.description == "block flow-root list-item")
        }

        @Test func `inline flow factory creates correct value`() {
            let inlineFlow = W3C.CSS.DisplayListitemFactory.create(outer: .inline, inner: .flow)
            #expect(inlineFlow == W3C.CSS.DisplayListitem.inlineFlowListItem)
            #expect(inlineFlow.description == "inline flow list-item")
        }

        @Test func `inline flowRoot factory creates correct value`() {
            let inlineFlowRoot = W3C.CSS.DisplayListitemFactory.create(outer: .inline, inner: .flowRoot)
            #expect(inlineFlowRoot == W3C.CSS.DisplayListitem.inlineFlowRootListItem)
            #expect(inlineFlowRoot.description == "inline flow-root list-item")
        }

        @Test func `unsupported combination falls back to listItem`() {
            let unsupported = W3C.CSS.DisplayListitemFactory.create(outer: .block, inner: .flex)
            #expect(unsupported == W3C.CSS.DisplayListitem.listItem)
        }

        @Test func `runIn outer falls back to listItem`() {
            let runInFlow = W3C.CSS.DisplayListitemFactory.create(outer: .runIn, inner: .flow)
            #expect(runInFlow == W3C.CSS.DisplayListitem.listItem)
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - CSS Specification` {
        @Test func `listItem matches CSS specification`() {

            #expect(W3C.CSS.DisplayListitem.listItem.rawValue == "list-item")
            #expect(W3C.CSS.DisplayListitem.listItem.description == "list-item")
        }

        @Test func `blockFlowListItem matches CSS specification`() {

            #expect(W3C.CSS.DisplayListitem.blockFlowListItem.rawValue == "block flow list-item")
            #expect(W3C.CSS.DisplayListitem.blockFlowListItem.description == "block flow list-item")
        }

        @Test func `blockFlowRootListItem matches CSS specification`() {

            #expect(W3C.CSS.DisplayListitem.blockFlowRootListItem.rawValue == "block flow-root list-item")
            #expect(W3C.CSS.DisplayListitem.blockFlowRootListItem.description == "block flow-root list-item")
        }

        @Test func `inlineFlowListItem matches CSS specification`() {

            #expect(W3C.CSS.DisplayListitem.inlineFlowListItem.rawValue == "inline flow list-item")
            #expect(W3C.CSS.DisplayListitem.inlineFlowListItem.description == "inline flow list-item")
        }

        @Test func `inlineFlowRootListItem matches CSS specification`() {

            #expect(W3C.CSS.DisplayListitem.inlineFlowRootListItem.rawValue == "inline flow-root list-item")
            #expect(W3C.CSS.DisplayListitem.inlineFlowRootListItem.description == "inline flow-root list-item")
        }

        @Test func `all specification values are present`() {

            let allValues: Set<W3C.CSS.DisplayListitem> = [
                .listItem, .blockFlowListItem, .blockFlowRootListItem,
                .inlineFlowListItem, .inlineFlowRootListItem,
            ]
            #expect(allValues.count == 5)
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Edge Cases` {
        @Test func `case insensitive raw value lookup fails`() {
            #expect(W3C.CSS.DisplayListitem(rawValue: "LIST-ITEM") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "Block Flow List-Item") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "INLINE FLOW LIST-ITEM") == nil)
        }

        @Test func `whitespace in raw value fails`() {
            #expect(W3C.CSS.DisplayListitem(rawValue: " list-item") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "list-item ") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "block  flow list-item") == nil)
        }

        @Test func `similar but incorrect values fail`() {
            #expect(W3C.CSS.DisplayListitem(rawValue: "listitem") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "list_item") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "block-flow-list-item") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "list item") == nil)
        }

        @Test func `multi-word values with spaces are parsed correctly`() {
            #expect(
                W3C.CSS.DisplayListitem(rawValue: "block flow list-item") == W3C.CSS.DisplayListitem.blockFlowListItem
            )
            #expect(
                W3C.CSS.DisplayListitem(rawValue: "inline flow-root list-item")
                    == W3C.CSS.DisplayListitem.inlineFlowRootListItem
            )
        }

        @Test func `missing list-item suffix fails`() {
            #expect(W3C.CSS.DisplayListitem(rawValue: "block flow") == nil)
            #expect(W3C.CSS.DisplayListitem(rawValue: "inline flow-root") == nil)
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Semantic Categories` {
        @Test func `block-level list items`() {
            let blockLevel: [W3C.CSS.DisplayListitem] = [
                .blockFlowListItem, .blockFlowRootListItem,
            ]
            for value in blockLevel {
                #expect(value.description.hasPrefix("block"))
            }
        }

        @Test func `inline-level list items`() {
            let inlineLevel: [W3C.CSS.DisplayListitem] = [
                .inlineFlowListItem, .inlineFlowRootListItem,
            ]
            for value in inlineLevel {
                #expect(value.description.hasPrefix("inline"))
            }
        }

        @Test func `flow-based list items`() {
            let flowBased: [W3C.CSS.DisplayListitem] = [
                .blockFlowListItem, .inlineFlowListItem,
            ]
            for value in flowBased {
                #expect(value.description.contains("flow"))
                #expect(!value.description.contains("flow-root"))
            }
        }

        @Test func `flow-root-based list items`() {
            let flowRootBased: [W3C.CSS.DisplayListitem] = [
                .blockFlowRootListItem, .inlineFlowRootListItem,
            ]
            for value in flowRootBased {
                #expect(value.description.contains("flow-root"))
            }
        }

        @Test func `all values end with list-item`() {
            let allValues: [W3C.CSS.DisplayListitem] = [
                .listItem, .blockFlowListItem, .blockFlowRootListItem,
                .inlineFlowListItem, .inlineFlowRootListItem,
            ]
            for value in allValues {
                #expect(value.description.hasSuffix("list-item"))
            }
        }
    }
}

extension `DisplayListitem Tests` {
    @Suite
    struct `DisplayListitem - Marker Semantics` {
        @Test func `all values generate list markers`() {

            let allValues: [W3C.CSS.DisplayListitem] = [
                .listItem, .blockFlowListItem, .blockFlowRootListItem,
                .inlineFlowListItem, .inlineFlowRootListItem,
            ]
            for value in allValues {
                #expect(value.description.contains("list-item"))
            }
        }

        @Test func `simple listItem is default`() {

            #expect(W3C.CSS.DisplayListitem.listItem.description == "list-item")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `DisplayListitem - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `displayListitem raw value lookup 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayListitem(rawValue: "list-item")
                _ = W3C.CSS.DisplayListitem(rawValue: "block flow list-item")
                _ = W3C.CSS.DisplayListitem(rawValue: "inline flow-root list-item")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayListitem equality comparison 100K times`() {
            let listItem = W3C.CSS.DisplayListitem.listItem
            let blockFlow = W3C.CSS.DisplayListitem.blockFlowListItem
            for _ in 0..<100_000 {
                _ = listItem == blockFlow
                _ = listItem == listItem
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayListitem description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayListitem.listItem.description
                _ = W3C.CSS.DisplayListitem.blockFlowListItem.description
                _ = W3C.CSS.DisplayListitem.inlineFlowRootListItem.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayListitem factory creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayListitemFactory.create(outer: .block, inner: .flow)
                _ = W3C.CSS.DisplayListitemFactory.create(outer: .inline, inner: .flowRoot)
            }
        }
    }
}
