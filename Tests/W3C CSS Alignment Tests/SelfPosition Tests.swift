import Testing

@testable import W3C_CSS_Shared

enum `SelfPosition Tests` {}

extension `SelfPosition Tests` {
    @Suite
    struct `SelfPosition - Initialization` {
        @Test(arguments: [
            (W3C.CSS.SelfPosition.center, "center"),
            (W3C.CSS.SelfPosition.start, "start"),
            (W3C.CSS.SelfPosition.end, "end"),
            (W3C.CSS.SelfPosition.selfStart, "self-start"),
            (W3C.CSS.SelfPosition.selfEnd, "self-end"),
            (W3C.CSS.SelfPosition.flexStart, "flex-start"),
            (W3C.CSS.SelfPosition.flexEnd, "flex-end"),
        ])
        func `self position renders with correct description`(
            position: W3C.CSS.SelfPosition,
            expected: String
        ) {
            #expect(position.description == expected)
        }

        @Test func `center value is correct`() {
            let center = W3C.CSS.SelfPosition.center
            #expect(center.description == "center")
        }

        @Test func `start value is correct`() {
            let start = W3C.CSS.SelfPosition.start
            #expect(start.description == "start")
        }

        @Test func `end value is correct`() {
            let end = W3C.CSS.SelfPosition.end
            #expect(end.description == "end")
        }

        @Test func `self-start value is correct`() {
            let selfStart = W3C.CSS.SelfPosition.selfStart
            #expect(selfStart.description == "self-start")
        }

        @Test func `self-end value is correct`() {
            let selfEnd = W3C.CSS.SelfPosition.selfEnd
            #expect(selfEnd.description == "self-end")
        }

        @Test func `flex-start value is correct`() {
            let flexStart = W3C.CSS.SelfPosition.flexStart
            #expect(flexStart.description == "flex-start")
        }

        @Test func `flex-end value is correct`() {
            let flexEnd = W3C.CSS.SelfPosition.flexEnd
            #expect(flexEnd.description == "flex-end")
        }
    }
}

extension `SelfPosition Tests` {
    @Suite
    struct `SelfPosition - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let center1 = W3C.CSS.SelfPosition.center
            let center2 = W3C.CSS.SelfPosition.center
            #expect(center1 == center2)
        }

        @Test func `different values are not equal`() {
            let center = W3C.CSS.SelfPosition.center
            let flexStart = W3C.CSS.SelfPosition.flexStart
            #expect(center != flexStart)
        }

        @Test func `self-start is not equal to self-end`() {
            let selfStart = W3C.CSS.SelfPosition.selfStart
            let selfEnd = W3C.CSS.SelfPosition.selfEnd
            #expect(selfStart != selfEnd)
        }

        @Test func `flex-start is not equal to flex-end`() {
            let flexStart = W3C.CSS.SelfPosition.flexStart
            let flexEnd = W3C.CSS.SelfPosition.flexEnd
            #expect(flexStart != flexEnd)
        }

        @Test func `all values are distinct`() {
            let values = [
                W3C.CSS.SelfPosition.center,
                W3C.CSS.SelfPosition.start,
                W3C.CSS.SelfPosition.end,
                W3C.CSS.SelfPosition.selfStart,
                W3C.CSS.SelfPosition.selfEnd,
                W3C.CSS.SelfPosition.flexStart,
                W3C.CSS.SelfPosition.flexEnd,
            ]
            let uniqueValues = Set(values)
            #expect(uniqueValues.count == values.count)
        }
    }
}

extension `SelfPosition Tests` {
    @Suite
    struct `SelfPosition - CaseIterable Conformance` {
        @Test func `all cases contains all position values`() {
            let allCases = W3C.CSS.SelfPosition.allCases
            #expect(allCases.count == 7)
            #expect(allCases.contains(.center))
            #expect(allCases.contains(.start))
            #expect(allCases.contains(.end))
            #expect(allCases.contains(.selfStart))
            #expect(allCases.contains(.selfEnd))
            #expect(allCases.contains(.flexStart))
            #expect(allCases.contains(.flexEnd))
        }

        @Test func `can iterate over all cases`() {
            var count = 0
            for position in W3C.CSS.SelfPosition.allCases {
                #expect(position.description == position.rawValue)
                count += 1
            }
            #expect(count == 7)
        }

        @Test func `all positions property matches all cases`() {
            let allPositions = W3C.CSS.SelfPosition.allPositions
            let allCases = W3C.CSS.SelfPosition.allCases
            #expect(allPositions.count == allCases.count)
            for position in allCases {
                #expect(allPositions.contains(position))
            }
        }
    }
}

extension `SelfPosition Tests` {
    @Suite
    struct `SelfPosition - RawRepresentable Conformance` {
        @Test func `raw values match CSS specifications`() {
            #expect(W3C.CSS.SelfPosition.center.rawValue == "center")
            #expect(W3C.CSS.SelfPosition.start.rawValue == "start")
            #expect(W3C.CSS.SelfPosition.end.rawValue == "end")
            #expect(W3C.CSS.SelfPosition.selfStart.rawValue == "self-start")
            #expect(W3C.CSS.SelfPosition.selfEnd.rawValue == "self-end")
            #expect(W3C.CSS.SelfPosition.flexStart.rawValue == "flex-start")
            #expect(W3C.CSS.SelfPosition.flexEnd.rawValue == "flex-end")
        }

        @Test func `description uses raw value`() {
            for position in W3C.CSS.SelfPosition.allCases {
                #expect(position.description == position.rawValue)
            }
        }

        @Test(arguments: [
            ("center", W3C.CSS.SelfPosition.center),
            ("start", W3C.CSS.SelfPosition.start),
            ("end", W3C.CSS.SelfPosition.end),
            ("self-start", W3C.CSS.SelfPosition.selfStart),
            ("self-end", W3C.CSS.SelfPosition.selfEnd),
            ("flex-start", W3C.CSS.SelfPosition.flexStart),
            ("flex-end", W3C.CSS.SelfPosition.flexEnd),
        ])
        func `initialization from raw value works correctly`(
            rawValue: String,
            expected: W3C.CSS.SelfPosition
        ) {
            let position = W3C.CSS.SelfPosition(rawValue: rawValue)
            #expect(position == expected)
        }

        @Test func `initialization with invalid raw value returns nil`() {
            let invalid = W3C.CSS.SelfPosition(rawValue: "invalid")
            #expect(invalid == nil)
        }
    }
}

extension `SelfPosition Tests` {
    @Suite
    struct `SelfPosition - CSS Property Usage` {
        @Test func `self position renders correctly in align-self property`() {
            let alignSelf = "align-self: \(W3C.CSS.SelfPosition.center)"
            #expect(alignSelf == "align-self: center")
        }

        @Test func `self position renders correctly in justify-self property`() {
            let justifySelf = "justify-self: \(W3C.CSS.SelfPosition.flexStart)"
            #expect(justifySelf == "justify-self: flex-start")
        }

        @Test func `self-start renders correctly in align-self property`() {
            let alignSelf = "align-self: \(W3C.CSS.SelfPosition.selfStart)"
            #expect(alignSelf == "align-self: self-start")
        }

        @Test func `self-end renders correctly in justify-self property`() {
            let justifySelf = "justify-self: \(W3C.CSS.SelfPosition.selfEnd)"
            #expect(justifySelf == "justify-self: self-end")
        }

        @Test func `start renders correctly in align-self property`() {
            let alignSelf = "align-self: \(W3C.CSS.SelfPosition.start)"
            #expect(alignSelf == "align-self: start")
        }

        @Test func `end renders correctly in justify-self property`() {
            let justifySelf = "justify-self: \(W3C.CSS.SelfPosition.end)"
            #expect(justifySelf == "justify-self: end")
        }
    }
}

extension `SelfPosition Tests` {
    @Suite
    struct `SelfPosition - Edge Cases` {
        @Test func `center positions element in the center`() {
            let center = W3C.CSS.SelfPosition.center
            #expect(center.description == "center")
            #expect(center.rawValue == "center")
        }

        @Test func `start and end are logical positions`() {
            let start = W3C.CSS.SelfPosition.start
            let end = W3C.CSS.SelfPosition.end
            #expect(start.description == "start")
            #expect(end.description == "end")
            #expect(start != end)
        }

        @Test func `self-start and self-end are self-specific positions`() {
            let selfStart = W3C.CSS.SelfPosition.selfStart
            let selfEnd = W3C.CSS.SelfPosition.selfEnd
            #expect(selfStart.description.contains("self"))
            #expect(selfEnd.description.contains("self"))
            #expect(selfStart != selfEnd)
        }

        @Test func `flex-start and flex-end are flex-specific positions`() {
            let flexStart = W3C.CSS.SelfPosition.flexStart
            let flexEnd = W3C.CSS.SelfPosition.flexEnd
            #expect(flexStart.description.contains("flex"))
            #expect(flexEnd.description.contains("flex"))
            #expect(flexStart != flexEnd)
        }

        @Test func `all positions property contains all values`() {
            let allPositions = W3C.CSS.SelfPosition.allPositions
            #expect(allPositions.count == 7)
            #expect(allPositions.contains(.center))
            #expect(allPositions.contains(.start))
            #expect(allPositions.contains(.end))
            #expect(allPositions.contains(.selfStart))
            #expect(allPositions.contains(.selfEnd))
            #expect(allPositions.contains(.flexStart))
            #expect(allPositions.contains(.flexEnd))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `SelfPosition - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `self position description 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.SelfPosition.center.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `self position equality 100K times`() {
            let center = W3C.CSS.SelfPosition.center
            let flexStart = W3C.CSS.SelfPosition.flexStart
            for _ in 0..<100_000 {
                _ = center == flexStart
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `self position hashing 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.SelfPosition.selfStart.hashValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `self position iteration 100K times`() {
            for _ in 0..<100_000 {
                for _ in W3C.CSS.SelfPosition.allCases {

                }
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `self position raw value initialization 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.SelfPosition(rawValue: "center")
            }
        }
    }
}
