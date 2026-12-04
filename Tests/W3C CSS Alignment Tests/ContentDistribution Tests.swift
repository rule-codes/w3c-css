import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Alignment

enum `ContentDistribution Tests` {}

extension `ContentDistribution Tests` {
    @Suite
    struct `ContentDistribution - Initialization` {
        @Test(arguments: [
            (W3C.CSS.ContentDistribution.spaceBetween, "space-between"),
            (W3C.CSS.ContentDistribution.spaceAround, "space-around"),
            (W3C.CSS.ContentDistribution.spaceEvenly, "space-evenly"),
            (W3C.CSS.ContentDistribution.stretch, "stretch"),
        ])
        func `content distribution renders with correct description`(
            distribution: W3C.CSS.ContentDistribution,
            expected: String
        ) {
            #expect(distribution.description == expected)
        }

        @Test func `space-between value is correct`() {
            let spaceBetween = W3C.CSS.ContentDistribution.spaceBetween
            #expect(spaceBetween.description == "space-between")
        }

        @Test func `space-around value is correct`() {
            let spaceAround = W3C.CSS.ContentDistribution.spaceAround
            #expect(spaceAround.description == "space-around")
        }

        @Test func `space-evenly value is correct`() {
            let spaceEvenly = W3C.CSS.ContentDistribution.spaceEvenly
            #expect(spaceEvenly.description == "space-evenly")
        }

        @Test func `stretch value is correct`() {
            let stretch = W3C.CSS.ContentDistribution.stretch
            #expect(stretch.description == "stretch")
        }
    }
}

extension `ContentDistribution Tests` {
    @Suite
    struct `ContentDistribution - Hashable Conformance` {
        @Test func `equal values are equal`() {
            let spaceBetween1 = W3C.CSS.ContentDistribution.spaceBetween
            let spaceBetween2 = W3C.CSS.ContentDistribution.spaceBetween
            #expect(spaceBetween1 == spaceBetween2)
        }

        @Test func `different values are not equal`() {
            let spaceBetween = W3C.CSS.ContentDistribution.spaceBetween
            let spaceAround = W3C.CSS.ContentDistribution.spaceAround
            #expect(spaceBetween != spaceAround)
        }

        @Test func `stretch is not equal to space-evenly`() {
            let stretch = W3C.CSS.ContentDistribution.stretch
            let spaceEvenly = W3C.CSS.ContentDistribution.spaceEvenly
            #expect(stretch != spaceEvenly)
        }

        @Test func `all values are distinct`() {
            let values = [
                W3C.CSS.ContentDistribution.spaceBetween,
                W3C.CSS.ContentDistribution.spaceAround,
                W3C.CSS.ContentDistribution.spaceEvenly,
                W3C.CSS.ContentDistribution.stretch,
            ]
            let uniqueValues = Set(values)
            #expect(uniqueValues.count == values.count)
        }
    }
}

extension `ContentDistribution Tests` {
    @Suite
    struct `ContentDistribution - CaseIterable Conformance` {
        @Test func `all cases contains all distribution values`() {
            let allCases = W3C.CSS.ContentDistribution.allCases
            #expect(allCases.count == 4)
            #expect(allCases.contains(.spaceBetween))
            #expect(allCases.contains(.spaceAround))
            #expect(allCases.contains(.spaceEvenly))
            #expect(allCases.contains(.stretch))
        }

        @Test func `can iterate over all cases`() {
            var count = 0
            for distribution in W3C.CSS.ContentDistribution.allCases {
                #expect(distribution.description == distribution.rawValue)
                count += 1
            }
            #expect(count == 4)
        }
    }
}

extension `ContentDistribution Tests` {
    @Suite
    struct `ContentDistribution - RawRepresentable Conformance` {
        @Test func `raw values match CSS specifications`() {
            #expect(W3C.CSS.ContentDistribution.spaceBetween.rawValue == "space-between")
            #expect(W3C.CSS.ContentDistribution.spaceAround.rawValue == "space-around")
            #expect(W3C.CSS.ContentDistribution.spaceEvenly.rawValue == "space-evenly")
            #expect(W3C.CSS.ContentDistribution.stretch.rawValue == "stretch")
        }

        @Test func `description uses raw value`() {
            for distribution in W3C.CSS.ContentDistribution.allCases {
                #expect(distribution.description == distribution.rawValue)
            }
        }
    }
}

extension `ContentDistribution Tests` {
    @Suite
    struct `ContentDistribution - CSS Property Usage` {
        @Test func `content distribution renders correctly in align-content property`() {
            let alignContent = "align-content: \(W3C.CSS.ContentDistribution.spaceBetween)"
            #expect(alignContent == "align-content: space-between")
        }

        @Test func `content distribution renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.ContentDistribution.spaceAround)"
            #expect(justifyContent == "justify-content: space-around")
        }

        @Test func `space-evenly renders correctly in align-content property`() {
            let alignContent = "align-content: \(W3C.CSS.ContentDistribution.spaceEvenly)"
            #expect(alignContent == "align-content: space-evenly")
        }

        @Test func `stretch renders correctly in justify-content property`() {
            let justifyContent = "justify-content: \(W3C.CSS.ContentDistribution.stretch)"
            #expect(justifyContent == "justify-content: stretch")
        }
    }
}

extension `ContentDistribution Tests` {
    @Suite
    struct `ContentDistribution - Edge Cases` {
        @Test func `space-between distributes items evenly with first and last at edges`() {
            let spaceBetween = W3C.CSS.ContentDistribution.spaceBetween
            #expect(spaceBetween.description == "space-between")
            #expect(spaceBetween.rawValue == "space-between")
        }

        @Test func `space-around adds equal space around each item`() {
            let spaceAround = W3C.CSS.ContentDistribution.spaceAround
            #expect(spaceAround.description == "space-around")
            #expect(spaceAround.rawValue == "space-around")
        }

        @Test func `space-evenly distributes space equally including edges`() {
            let spaceEvenly = W3C.CSS.ContentDistribution.spaceEvenly
            #expect(spaceEvenly.description == "space-evenly")
            #expect(spaceEvenly.rawValue == "space-evenly")
        }

        @Test func `stretch expands items to fill container`() {
            let stretch = W3C.CSS.ContentDistribution.stretch
            #expect(stretch.description == "stretch")
            #expect(stretch.rawValue == "stretch")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `ContentDistribution - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `content distribution description 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.ContentDistribution.spaceBetween.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `content distribution equality 100K times`() {
            let spaceBetween = W3C.CSS.ContentDistribution.spaceBetween
            let spaceAround = W3C.CSS.ContentDistribution.spaceAround
            for _ in 0..<100_000 {
                _ = spaceBetween == spaceAround
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `content distribution hashing 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.ContentDistribution.stretch.hashValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `content distribution iteration 100K times`() {
            for _ in 0..<100_000 {
                for _ in W3C.CSS.ContentDistribution.allCases {

                }
            }
        }
    }
}
