import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Values

enum `Position Tests` {}

extension `Position Tests` {
    @Suite
    struct `Position - Single Keyword` {
        @Test(arguments: [
            (W3C.CSS.Position.keyword(.center), "center"),
            (W3C.CSS.Position.keyword(.top), "top"),
            (W3C.CSS.Position.keyword(.right), "right"),
            (W3C.CSS.Position.keyword(.bottom), "bottom"),
            (W3C.CSS.Position.keyword(.left), "left"),
        ])
        func `single keyword renders correctly`(
            position: W3C.CSS.Position,
            expected: String
        ) {
            #expect(position.description == expected)
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Single Value` {
        @Test func `pixel value renders correctly`() {
            #expect(W3C.CSS.Position.value(.px(50)).description == "50px")
        }

        @Test func `percentage value renders correctly`() {
            #expect(W3C.CSS.Position.value(.percentage(25)).description == "25%")
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Two Keywords` {
        @Test(arguments: [
            (W3C.CSS.Position.keywords(.top, .left), "top left"),
            (W3C.CSS.Position.keywords(.bottom, .right), "bottom right"),
            (W3C.CSS.Position.keywords(.center, .center), "center center"),
        ])
        func `two keywords render correctly`(
            position: W3C.CSS.Position,
            expected: String
        ) {
            #expect(position.description == expected)
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Keyword and Value` {
        @Test func `keyword and pixel value renders correctly`() {
            #expect(W3C.CSS.Position.keywordValue(.top, .px(20)).description == "top 20px")
        }

        @Test func `keyword and percentage value renders correctly`() {
            #expect(W3C.CSS.Position.keywordValue(.left, .percentage(30)).description == "left 30%")
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Value and Keyword` {
        @Test func `pixel value and keyword renders correctly`() {
            #expect(W3C.CSS.Position.valueKeyword(.px(20), .top).description == "20px top")
        }

        @Test func `percentage value and keyword renders correctly`() {
            #expect(W3C.CSS.Position.valueKeyword(.percentage(30), .left).description == "30% left")
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Two Values` {
        @Test(arguments: [
            (W3C.CSS.Position.values(.px(10), .px(20)), "10px 20px"),
            (W3C.CSS.Position.values(.percentage(25), .percentage(75)), "25% 75%"),
            (W3C.CSS.Position.values(.px(10), .percentage(50)), "10px 50%"),
        ])
        func `two values render correctly`(
            position: W3C.CSS.Position,
            expected: String
        ) {
            #expect(position.description == expected)
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Offsets` {
        @Test func `top-left offset renders correctly`() {
            #expect(W3C.CSS.Position.offsets(.top, .px(10), .left, .px(20)).description == "top 10px left 20px")
        }

        @Test func `bottom-right offset renders correctly`() {
            #expect(
                W3C.CSS.Position.offsets(.bottom, .percentage(25), .right, .percentage(50)).description
                    == "bottom 25% right 50%"
            )
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Static Constants` {
        @Test(arguments: [
            (W3C.CSS.Position.center, "center"),
            (W3C.CSS.Position.top, "top"),
            (W3C.CSS.Position.right, "right"),
            (W3C.CSS.Position.bottom, "bottom"),
            (W3C.CSS.Position.left, "left"),
            (W3C.CSS.Position.topLeft, "top left"),
            (W3C.CSS.Position.topRight, "top right"),
            (W3C.CSS.Position.bottomLeft, "bottom left"),
            (W3C.CSS.Position.bottomRight, "bottom right"),
        ])
        func `static constants render correctly`(
            position: W3C.CSS.Position,
            expected: String
        ) {
            #expect(position.description == expected)
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Hashable Conformance` {
        @Test func `equal positions are equal`() {
            #expect(W3C.CSS.Position.center == W3C.CSS.Position.keyword(.center))
            #expect(W3C.CSS.Position.topLeft == W3C.CSS.Position.keywords(.top, .left))
        }

        @Test func `equal values are equal`() {
            #expect(W3C.CSS.Position.value(.px(50)) == W3C.CSS.Position.value(.px(50)))
            #expect(W3C.CSS.Position.values(.px(10), .px(20)) == W3C.CSS.Position.values(.px(10), .px(20)))
        }

        @Test func `different values are not equal`() {
            #expect(W3C.CSS.Position.value(.px(50)) != W3C.CSS.Position.value(.px(75)))
            #expect(W3C.CSS.Position.values(.px(10), .px(20)) != W3C.CSS.Position.values(.px(10), .px(30)))
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - CSS Property Usage` {
        @Test func `position renders correctly in background-position property`() {
            let backgroundPosition = "background-position: \(W3C.CSS.Position.center)"
            #expect(backgroundPosition == "background-position: center")
        }

        @Test func `position renders correctly in transform-origin property`() {
            let transformOrigin = "transform-origin: \(W3C.CSS.Position.topLeft)"
            #expect(transformOrigin == "transform-origin: top left")
        }

        @Test func `position renders correctly in object-position property`() {
            let objectPosition = "object-position: \(W3C.CSS.Position.values(.percentage(25), .px(10)))"
            #expect(objectPosition == "object-position: 25% 10px")
        }
    }
}

extension `Position Tests` {
    @Suite
    struct `Position - Edge Cases` {
        @Test func `zero pixel values`() {
            #expect(W3C.CSS.Position.value(.px(0)).description == "0px")
            #expect(W3C.CSS.Position.values(.px(0), .px(0)).description == "0px 0px")
        }

        @Test func `negative values`() {
            #expect(W3C.CSS.Position.value(.px(-10)).description == "-10px")
            #expect(W3C.CSS.Position.values(.px(-5), .px(-15)).description == "-5px -15px")
        }

        @Test func `large percentage values`() {
            #expect(W3C.CSS.Position.value(.percentage(100)).description == "100%")
            #expect(W3C.CSS.Position.values(.percentage(0), .percentage(100)).description == "0% 100%")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `Position - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `position keyword creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.Position.keyword(.center)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `position values creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Position.values(.px(i), .px(i + 1))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `position comparison 100K times`() {
            let pos1 = W3C.CSS.Position.center
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Position.values(.px(i), .px(i)) == pos1
            }
        }
    }
}
