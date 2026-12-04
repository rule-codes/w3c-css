import Testing
import W3C
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Masking

enum `Shape Tests` {}

extension `Shape Tests` {
    @Suite
    struct `Shape - Rect Initialization` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect initializes with 10px 100px 100px 10px`() {
            let shape = W3C.CSS.Shape.rect(top: .px(10), right: .px(100), bottom: .px(100), left: .px(10))
            #expect(shape.description == "rect(10px, 100px, 100px, 10px)")
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect initializes with zero values`() {
            let shape = W3C.CSS.Shape.rect(top: .px(0), right: .px(0), bottom: .px(0), left: .px(0))
            #expect(shape.description == "rect(0px, 0px, 0px, 0px)")
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect initializes with 20px all sides`() {
            let shape = W3C.CSS.Shape.rect(top: .px(20), right: .px(20), bottom: .px(20), left: .px(20))
            #expect(shape.description == "rect(20px, 20px, 20px, 20px)")
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect factory method with Double values works correctly`() {
            let shape = W3C.CSS.Shape.rect(
                top: Double(10),
                right: Double(100),
                bottom: Double(100),
                left: Double(10)
            )
            #expect(shape.description == "rect(10px, 100px, 100px, 10px)")
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect with uniform values works correctly`() {
            let shape = W3C.CSS.Shape.rect(all: 20)
            #expect(shape.description == "rect(20px, 20px, 20px, 20px)")
        }
    }
}

extension `Shape Tests` {
    @Suite
    struct `Shape - Static Properties` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `auto property returns auto rect`() {
            let shape = W3C.CSS.Shape.auto
            #expect(shape.description == "rect(auto, auto, auto, auto)")
        }
    }
}

extension `Shape Tests` {
    @Suite
    struct `Shape - Hashable Conformance` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `equal shapes are equal`() {
            let shape1 = W3C.CSS.Shape.rect(top: .px(10), right: .px(100), bottom: .px(100), left: .px(10))
            let shape2 = W3C.CSS.Shape.rect(top: .px(10), right: .px(100), bottom: .px(100), left: .px(10))
            #expect(shape1 == shape2)
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `different shapes are not equal`() {
            let shape1 = W3C.CSS.Shape.rect(top: .px(10), right: .px(100), bottom: .px(100), left: .px(10))
            let shape2 = W3C.CSS.Shape.rect(top: .px(20), right: .px(100), bottom: .px(100), left: .px(10))
            #expect(shape1 != shape2)
        }
    }
}

extension `Shape Tests` {
    @Suite
    struct `Shape - Deprecation` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `shape is marked as deprecated`() {

            let shape = W3C.CSS.Shape.rect(all: 10)
            #expect(shape.description.contains("rect"))
        }
    }
}

extension `Shape Tests` {
    @Suite
    struct `Shape - Edge Cases` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect with zero values`() {
            let shape = W3C.CSS.Shape.rect(all: 0)
            #expect(shape.description == "rect(0px, 0px, 0px, 0px)")
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test func `rect with large values`() {
            let shape = W3C.CSS.Shape.rect(
                top: .px(10000),
                right: .px(10000),
                bottom: .px(10000),
                left: .px(10000)
            )
            #expect(shape.description == "rect(10000px, 10000px, 10000px, 10000px)")
        }

    }
}

extension `Performance Tests` {
    @Suite
    struct `Shape - Performance` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test(.timeLimit(.minutes(1)))
        func `shape creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Shape.rect(all: Double(i % 100))
            }
        }

        @available(*, deprecated, message: "Tests a deprecated value")
        @Test(.timeLimit(.minutes(1)))
        func `shape description generation 100K times`() {
            let shape = W3C.CSS.Shape.rect(top: .px(10), right: .px(100), bottom: .px(100), left: .px(10))
            for _ in 0..<100_000 {
                _ = shape.description
            }
        }
    }
}
