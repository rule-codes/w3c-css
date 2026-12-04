import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Alignment

enum `ContentPosition Tests` {}

extension `ContentPosition Tests` {
    @Suite
    struct `ContentPosition - Initialization` {
        @Test(arguments: [
            (W3C.CSS.ContentPosition.center, "center"),
            (W3C.CSS.ContentPosition.start, "start"),
            (W3C.CSS.ContentPosition.end, "end"),
            (W3C.CSS.ContentPosition.flexStart, "flex-start"),
            (W3C.CSS.ContentPosition.flexEnd, "flex-end"),
            (W3C.CSS.ContentPosition.left, "left"),
            (W3C.CSS.ContentPosition.right, "right"),
        ])
        func `content position renders with correct description`(
            position: W3C.CSS.ContentPosition,
            expected: String
        ) {
            #expect(position.description == expected)
        }

        @Test func `center value is correct`() {
            let center = W3C.CSS.ContentPosition.center
            #expect(center.description == "center")
        }

        @Test func `start value is correct`() {
            let start = W3C.CSS.ContentPosition.start
            #expect(start.description == "start")
        }

        @Test func `end value is correct`() {
            let end = W3C.CSS.ContentPosition.end
            #expect(end.description == "end")
        }

        @Test func `flex-start value is correct`() {
            let flexStart = W3C.CSS.ContentPosition.flexStart
            #expect(flexStart.description == "flex-start")
        }

        @Test func `flex-end value is correct`() {
            let flexEnd = W3C.CSS.ContentPosition.flexEnd
            #expect(flexEnd.description == "flex-end")
        }

        @Test func `left value is correct`() {
            let left = W3C.CSS.ContentPosition.left
            #expect(left.description == "left")
        }

        @Test func `right value is correct`() {
            let right = W3C.CSS.ContentPosition.right
            #expect(right.description == "right")
        }
    }
}

extension `ContentPosition Tests` {
    @Suite
    struct `ContentPosition - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let center1 = W3C.CSS.ContentPosition.center
            let center2 = W3C.CSS.ContentPosition.center
            #expect(center1 == center2)
        }

        @Test func `different values are not equal`() {
            let center = W3C.CSS.ContentPosition.center
            let start = W3C.CSS.ContentPosition.start
            #expect(center != start)
        }

        @Test func `flex-start is not equal to flex-end`() {
            let flexStart = W3C.CSS.ContentPosition.flexStart
            let flexEnd = W3C.CSS.ContentPosition.flexEnd
            #expect(flexStart != flexEnd)
        }

        @Test func `left is not equal to right`() {
            let left = W3C.CSS.ContentPosition.left
            let right = W3C.CSS.ContentPosition.right
            #expect(left != right)
        }

        @Test func `all values are distinct`() {
            let values = [
                W3C.CSS.ContentPosition.center,
                W3C.CSS.ContentPosition.start,
                W3C.CSS.ContentPosition.end,
                W3C.CSS.ContentPosition.flexStart,
                W3C.CSS.ContentPosition.flexEnd,
                W3C.CSS.ContentPosition.left,
                W3C.CSS.ContentPosition.right,
            ]
            let uniqueValues = Set(values)
            #expect(uniqueValues.count == values.count)
        }
    }
}

extension `ContentPosition Tests` {
    @Suite
    struct `ContentPosition - CaseIterable Conformance` {
        @Test func `all cases contains all position values`() {
            let allCases = W3C.CSS.ContentPosition.allCases
            #expect(allCases.count == 7)
            #expect(allCases.contains(.center))
            #expect(allCases.contains(.start))
            #expect(allCases.contains(.end))
            #expect(allCases.contains(.flexStart))
            #expect(allCases.contains(.flexEnd))
            #expect(allCases.contains(.left))
            #expect(allCases.contains(.right))
        }

        @Test func `can iterate over all cases`() {
            var count = 0
            for position in W3C.CSS.ContentPosition.allCases {
                #expect(position.description == position.rawValue)
                count += 1
            }
            #expect(count == 7)
        }
    }
}

extension `ContentPosition Tests` {
    @Suite
    struct `ContentPosition - RawRepresentable Conformance` {
        @Test func `raw values match CSS specifications`() {
            #expect(W3C.CSS.ContentPosition.center.rawValue == "center")
            #expect(W3C.CSS.ContentPosition.start.rawValue == "start")
            #expect(W3C.CSS.ContentPosition.end.rawValue == "end")
            #expect(W3C.CSS.ContentPosition.flexStart.rawValue == "flex-start")
            #expect(W3C.CSS.ContentPosition.flexEnd.rawValue == "flex-end")
            #expect(W3C.CSS.ContentPosition.left.rawValue == "left")
            #expect(W3C.CSS.ContentPosition.right.rawValue == "right")
        }

        @Test func `description uses raw value`() {
            for position in W3C.CSS.ContentPosition.allCases {
                #expect(position.description == position.rawValue)
            }
        }
    }
}

extension `ContentPosition Tests` {
    @Suite
    struct `ContentPosition - CSS Property Usage` {
        @Test func `content position renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.ContentPosition.center)"
            #expect(justifyContent == "justify-content: center")
        }

        @Test func `flex-start renders correctly in align-content property`() {
            let alignContent = "align-content: \(W3C.CSS.ContentPosition.flexStart)"
            #expect(alignContent == "align-content: flex-start")
        }

        @Test func `start renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.ContentPosition.start)"
            #expect(justifyContent == "justify-content: start")
        }

        @Test func `end renders correctly in align-content property`() {
            let alignContent = "align-content: \(W3C.CSS.ContentPosition.end)"
            #expect(alignContent == "align-content: end")
        }

        @Test func `left renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.ContentPosition.left)"
            #expect(justifyContent == "justify-content: left")
        }

        @Test func `right renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.ContentPosition.right)"
            #expect(justifyContent == "justify-content: right")
        }
    }
}

extension `ContentPosition Tests` {
    @Suite
    struct `ContentPosition - Edge Cases` {
        @Test func `center positions content in the center`() {
            let center = W3C.CSS.ContentPosition.center
            #expect(center.description == "center")
            #expect(center.rawValue == "center")
        }

        @Test func `start and end are logical positions`() {
            let start = W3C.CSS.ContentPosition.start
            let end = W3C.CSS.ContentPosition.end
            #expect(start.description == "start")
            #expect(end.description == "end")
            #expect(start != end)
        }

        @Test func `flex-start and flex-end are flex-specific positions`() {
            let flexStart = W3C.CSS.ContentPosition.flexStart
            let flexEnd = W3C.CSS.ContentPosition.flexEnd
            #expect(flexStart.description.contains("flex"))
            #expect(flexEnd.description.contains("flex"))
            #expect(flexStart != flexEnd)
        }

        @Test func `left and right are physical positions`() {
            let left = W3C.CSS.ContentPosition.left
            let right = W3C.CSS.ContentPosition.right
            #expect(left.description == "left")
            #expect(right.description == "right")
            #expect(left != right)
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `ContentPosition - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `content position description 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.ContentPosition.center.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `content position equality 100K times`() {
            let center = W3C.CSS.ContentPosition.center
            let start = W3C.CSS.ContentPosition.start
            for _ in 0..<100_000 {
                _ = center == start
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `content position hashing 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.ContentPosition.flexStart.hashValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `content position iteration 100K times`() {
            for _ in 0..<100_000 {
                for _ in W3C.CSS.ContentPosition.allCases {

                }
            }
        }
    }
}
