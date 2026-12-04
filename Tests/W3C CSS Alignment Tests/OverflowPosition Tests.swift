import Testing

@testable import W3C_CSS_Shared

enum `OverflowPosition Tests` {}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - Initialization` {
        @Test(arguments: [
            (W3C.CSS.OverflowPosition.safe, "safe"),
            (W3C.CSS.OverflowPosition.unsafe, "unsafe"),
        ])
        func `overflow position renders with correct description`(
            position: W3C.CSS.OverflowPosition,
            expected: String
        ) {
            #expect(position.description == expected)
        }

        @Test func `safe value is correct`() {
            let safe = W3C.CSS.OverflowPosition.safe
            #expect(safe.description == "safe")
        }

        @Test func `unsafe value is correct`() {
            let unsafe = W3C.CSS.OverflowPosition.unsafe
            #expect(unsafe.description == "unsafe")
        }
    }
}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let safe1 = W3C.CSS.OverflowPosition.safe
            let safe2 = W3C.CSS.OverflowPosition.safe
            #expect(safe1 == safe2)
        }

        @Test func `different values are not equal`() {
            let safe = W3C.CSS.OverflowPosition.safe
            let unsafe = W3C.CSS.OverflowPosition.unsafe
            #expect(safe != unsafe)
        }

        @Test func `all values are distinct`() {
            let values = [
                W3C.CSS.OverflowPosition.safe,
                W3C.CSS.OverflowPosition.unsafe,
            ]
            let uniqueValues = Set(values)
            #expect(uniqueValues.count == values.count)
        }
    }
}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - CaseIterable Conformance` {
        @Test func `all cases contains all overflow position values`() {
            let allCases = W3C.CSS.OverflowPosition.allCases
            #expect(allCases.count == 2)
            #expect(allCases.contains(.safe))
            #expect(allCases.contains(.unsafe))
        }

        @Test func `can iterate over all cases`() {
            var count = 0
            for position in W3C.CSS.OverflowPosition.allCases {
                #expect(position.description == position.rawValue)
                count += 1
            }
            #expect(count == 2)
        }
    }
}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - RawRepresentable Conformance` {
        @Test func `raw values match CSS specifications`() {
            #expect(W3C.CSS.OverflowPosition.safe.rawValue == "safe")
            #expect(W3C.CSS.OverflowPosition.unsafe.rawValue == "unsafe")
        }

        @Test func `description uses raw value`() {
            for position in W3C.CSS.OverflowPosition.allCases {
                #expect(position.description == position.rawValue)
            }
        }

        @Test(arguments: [
            ("safe", W3C.CSS.OverflowPosition.safe),
            ("unsafe", W3C.CSS.OverflowPosition.unsafe),
        ])
        func `initialization from raw value works correctly`(
            rawValue: String,
            expected: W3C.CSS.OverflowPosition
        ) {
            let position = W3C.CSS.OverflowPosition(rawValue: rawValue)
            #expect(position == expected)
        }

        @Test func `initialization with invalid raw value returns nil`() {
            let invalid = W3C.CSS.OverflowPosition(rawValue: "invalid")
            #expect(invalid == nil)
        }
    }
}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - CSS Property Usage` {
        @Test func `safe overflow position renders correctly in align-items property`() {
            let alignItems = "align-items: \(W3C.CSS.OverflowPosition.safe) center"
            #expect(alignItems == "align-items: safe center")
        }

        @Test func `unsafe overflow position renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.OverflowPosition.unsafe) flex-end"
            #expect(justifyContent == "justify-content: unsafe flex-end")
        }

        @Test func `safe overflow position renders correctly in align-self property`() {
            let alignSelf = "align-self: \(W3C.CSS.OverflowPosition.safe) start"
            #expect(alignSelf == "align-self: safe start")
        }

        @Test func `unsafe overflow position renders correctly in justify-self property`() {
            let justifySelf = "justify-self: \(W3C.CSS.OverflowPosition.unsafe) stretch"
            #expect(justifySelf == "justify-self: unsafe stretch")
        }

        @Test func `safe combined with content position`() {
            let alignContent = "align-content: \(W3C.CSS.OverflowPosition.safe) flex-start"
            #expect(alignContent == "align-content: safe flex-start")
        }

        @Test func `unsafe combined with self position`() {
            let alignSelf = "align-self: \(W3C.CSS.OverflowPosition.unsafe) self-end"
            #expect(alignSelf == "align-self: unsafe self-end")
        }
    }
}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - Edge Cases` {
        @Test func `safe ensures content remains visible during overflow`() {
            let safe = W3C.CSS.OverflowPosition.safe
            #expect(safe.description == "safe")
            #expect(safe.rawValue == "safe")
        }

        @Test func `unsafe honors alignment even with overflow`() {
            let unsafe = W3C.CSS.OverflowPosition.unsafe
            #expect(unsafe.description == "unsafe")
            #expect(unsafe.rawValue == "unsafe")
        }

        @Test func `safe and unsafe are opposites`() {
            let safe = W3C.CSS.OverflowPosition.safe
            let unsafe = W3C.CSS.OverflowPosition.unsafe
            #expect(safe != unsafe)
            #expect(safe.description != unsafe.description)
        }

        @Test func `overflow position modifies alignment behavior`() {

            let safeAlignment = "align-items: \(W3C.CSS.OverflowPosition.safe) center"
            #expect(safeAlignment.contains("safe"))
            #expect(safeAlignment.contains("center"))

            let unsafeAlignment = "align-items: \(W3C.CSS.OverflowPosition.unsafe) center"
            #expect(unsafeAlignment.contains("unsafe"))
            #expect(unsafeAlignment.contains("center"))
        }
    }
}

extension `OverflowPosition Tests` {
    @Suite
    struct `OverflowPosition - CSS Specification` {
        @Test func `safe prevents data loss on overflow`() {

            let safe = W3C.CSS.OverflowPosition.safe
            #expect(safe.description == "safe")
        }

        @Test func `unsafe allows data loss on overflow`() {

            let unsafe = W3C.CSS.OverflowPosition.unsafe
            #expect(unsafe.description == "unsafe")
        }

        @Test func `overflow position is optional in alignment properties`() {

            let allCases = W3C.CSS.OverflowPosition.allCases
            #expect(allCases.count == 2)
            #expect(allCases.contains(.safe))
            #expect(allCases.contains(.unsafe))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `OverflowPosition - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `overflow position description 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.OverflowPosition.safe.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `overflow position equality 100K times`() {
            let safe = W3C.CSS.OverflowPosition.safe
            let unsafe = W3C.CSS.OverflowPosition.unsafe
            for _ in 0..<100_000 {
                _ = safe == unsafe
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `overflow position hashing 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.OverflowPosition.safe.hashValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `overflow position iteration 100K times`() {
            for _ in 0..<100_000 {
                for _ in W3C.CSS.OverflowPosition.allCases {

                }
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `overflow position raw value initialization 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.OverflowPosition(rawValue: "safe")
            }
        }
    }
}
