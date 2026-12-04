import Testing

@testable import W3C_CSS_Shared

enum `BaselinePosition Tests` {}

extension `BaselinePosition Tests` {
    @Suite
    struct `BaselinePosition - Initialization` {
        @Test(arguments: [
            (W3C.CSS.BaselinePosition.firstBaseline, "first baseline"),
            (W3C.CSS.BaselinePosition.baseline, "baseline"),
            (W3C.CSS.BaselinePosition.lastBaseline, "last baseline"),
        ])
        func `baseline position renders with correct description`(
            position: W3C.CSS.BaselinePosition,
            expected: String
        ) {
            #expect(position.description == expected)
        }

        @Test func `first baseline value is correct`() {
            let firstBaseline = W3C.CSS.BaselinePosition.firstBaseline
            #expect(firstBaseline.description == "first baseline")
        }

        @Test func `baseline value is correct`() {
            let baseline = W3C.CSS.BaselinePosition.baseline
            #expect(baseline.description == "baseline")
        }

        @Test func `last baseline value is correct`() {
            let lastBaseline = W3C.CSS.BaselinePosition.lastBaseline
            #expect(lastBaseline.description == "last baseline")
        }
    }
}

extension `BaselinePosition Tests` {
    @Suite
    struct `BaselinePosition - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let baseline1 = W3C.CSS.BaselinePosition.baseline
            let baseline2 = W3C.CSS.BaselinePosition.baseline
            #expect(baseline1 == baseline2)
        }

        @Test func `different values are not equal`() {
            let baseline = W3C.CSS.BaselinePosition.baseline
            let firstBaseline = W3C.CSS.BaselinePosition.firstBaseline
            #expect(baseline != firstBaseline)
        }

        @Test func `first baseline is not equal to last baseline`() {
            let firstBaseline = W3C.CSS.BaselinePosition.firstBaseline
            let lastBaseline = W3C.CSS.BaselinePosition.lastBaseline
            #expect(firstBaseline != lastBaseline)
        }

        @Test func `all values are distinct`() {
            let values = [
                W3C.CSS.BaselinePosition.firstBaseline,
                W3C.CSS.BaselinePosition.baseline,
                W3C.CSS.BaselinePosition.lastBaseline,
            ]
            let uniqueValues = Set(values)
            #expect(uniqueValues.count == values.count)
        }
    }
}

extension `BaselinePosition Tests` {
    @Suite
    struct `BaselinePosition - CSS Property Usage` {
        @Test func `baseline position renders correctly in align-items property`() {
            let alignItems = "align-items: \(W3C.CSS.BaselinePosition.baseline)"
            #expect(alignItems == "align-items: baseline")
        }

        @Test func `first baseline renders correctly in align-items property`() {
            let alignItems = "align-items: \(W3C.CSS.BaselinePosition.firstBaseline)"
            #expect(alignItems == "align-items: first baseline")
        }

        @Test func `last baseline renders correctly in align-items property`() {
            let alignItems = "align-items: \(W3C.CSS.BaselinePosition.lastBaseline)"
            #expect(alignItems == "align-items: last baseline")
        }

        @Test func `baseline position renders correctly in align-self property`() {
            let alignSelf = "align-self: \(W3C.CSS.BaselinePosition.baseline)"
            #expect(alignSelf == "align-self: baseline")
        }

        @Test func `baseline position renders correctly in justify-items property`() {
            let justifyItems = "justify-items: \(W3C.CSS.BaselinePosition.firstBaseline)"
            #expect(justifyItems == "justify-items: first baseline")
        }
    }
}

extension `BaselinePosition Tests` {
    @Suite
    struct `BaselinePosition - Edge Cases` {
        @Test func `baseline is the default baseline alignment`() {
            let baseline = W3C.CSS.BaselinePosition.baseline
            #expect(baseline.description == "baseline")
            #expect(!baseline.description.contains("first"))
            #expect(!baseline.description.contains("last"))
        }

        @Test func `first baseline explicitly specifies first`() {
            let firstBaseline = W3C.CSS.BaselinePosition.firstBaseline
            #expect(firstBaseline.description.contains("first"))
        }

        @Test func `last baseline explicitly specifies last`() {
            let lastBaseline = W3C.CSS.BaselinePosition.lastBaseline
            #expect(lastBaseline.description.contains("last"))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `BaselinePosition - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `baseline position description 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.BaselinePosition.baseline.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `baseline position equality 100K times`() {
            let baseline = W3C.CSS.BaselinePosition.baseline
            let firstBaseline = W3C.CSS.BaselinePosition.firstBaseline
            for _ in 0..<100_000 {
                _ = baseline == firstBaseline
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `baseline position hashing 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.BaselinePosition.baseline.hashValue
            }
        }
    }
}
