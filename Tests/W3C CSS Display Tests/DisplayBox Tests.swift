import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

enum `DisplayBox Tests` {}

extension `DisplayBox Tests` {
    @Suite
    struct `DisplayBox - Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayBox.none, "none"),
            (W3C.CSS.DisplayBox.contents, "contents"),
        ])
        func `displayBox initializes with correct raw value and description`(
            value: W3C.CSS.DisplayBox,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayBox Tests` {
    @Suite
    struct `DisplayBox - Raw Value Initialization` {
        @Test func `creates displayBox from valid raw values`() {
            #expect(W3C.CSS.DisplayBox(rawValue: "none") == W3C.CSS.DisplayBox.none)
            #expect(W3C.CSS.DisplayBox(rawValue: "contents") == W3C.CSS.DisplayBox.contents)
        }

        @Test func `returns nil for invalid raw values`() {
            #expect(W3C.CSS.DisplayBox(rawValue: "invalid") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "block") == nil)
        }
    }
}

extension `DisplayBox Tests` {
    @Suite
    struct `DisplayBox - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let display1 = W3C.CSS.DisplayBox.none
            let display2 = W3C.CSS.DisplayBox.none
            #expect(display1 == display2)
        }

        @Test func `different values are not equal`() {
            let display1 = W3C.CSS.DisplayBox.none
            let display2 = W3C.CSS.DisplayBox.contents
            #expect(display1 != display2)
        }

        @Test func `hashable allows use in sets`() {
            let set: Set<W3C.CSS.DisplayBox> = [.none, .contents, .none]
            #expect(set.count == 2)
            #expect(set.contains(.none))
            #expect(set.contains(.contents))
        }

        @Test func `hashable allows use as dictionary keys`() {
            let dict: [W3C.CSS.DisplayBox: String] = [
                .none: "hidden",
                .contents: "unwrapped",
            ]
            #expect(dict[.none] == "hidden")
            #expect(dict[.contents] == "unwrapped")
        }
    }
}

extension `DisplayBox Tests` {
    @Suite
    struct `DisplayBox - CSS Property Usage` {
        @Test func `renders correctly in display property`() {
            let displayNone = "display: \(W3C.CSS.DisplayBox.none)"
            #expect(displayNone == "display: none")

            let displayContents = "display: \(W3C.CSS.DisplayBox.contents)"
            #expect(displayContents == "display: contents")
        }

        @Test func `none removes element from rendering`() {

            #expect(W3C.CSS.DisplayBox.none.description == "none")
        }

        @Test func `contents unwraps element box`() {

            #expect(W3C.CSS.DisplayBox.contents.description == "contents")
        }
    }
}

extension `DisplayBox Tests` {
    @Suite
    struct `DisplayBox - CSS Specification` {
        @Test func `none matches CSS specification`() {

            #expect(W3C.CSS.DisplayBox.none.rawValue == "none")
            #expect(W3C.CSS.DisplayBox.none.description == "none")
        }

        @Test func `contents matches CSS specification`() {

            #expect(W3C.CSS.DisplayBox.contents.rawValue == "contents")
            #expect(W3C.CSS.DisplayBox.contents.description == "contents")
        }

        @Test func `all specification values are present`() {

            let allValues: Set<W3C.CSS.DisplayBox> = [.none, .contents]
            #expect(allValues.count == 2)
        }
    }
}

extension `DisplayBox Tests` {
    @Suite
    struct `DisplayBox - Edge Cases` {
        @Test func `case insensitive raw value lookup fails`() {

            #expect(W3C.CSS.DisplayBox(rawValue: "NONE") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "None") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "CONTENTS") == nil)
        }

        @Test func `whitespace in raw value fails`() {
            #expect(W3C.CSS.DisplayBox(rawValue: " none") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "none ") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: " contents ") == nil)
        }

        @Test func `similar but incorrect values fail`() {
            #expect(W3C.CSS.DisplayBox(rawValue: "hidden") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "content") == nil)
            #expect(W3C.CSS.DisplayBox(rawValue: "none;") == nil)
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `DisplayBox - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `displayBox raw value lookup 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayBox(rawValue: "none")
                _ = W3C.CSS.DisplayBox(rawValue: "contents")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayBox equality comparison 100K times`() {
            let none = W3C.CSS.DisplayBox.none
            let contents = W3C.CSS.DisplayBox.contents
            for _ in 0..<100_000 {
                _ = none == contents
                _ = none == none
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayBox description generation 100K times`() {
            let none = W3C.CSS.DisplayBox.none
            let contents = W3C.CSS.DisplayBox.contents
            for _ in 0..<100_000 {
                _ = none.description
                _ = contents.description
            }
        }
    }
}
