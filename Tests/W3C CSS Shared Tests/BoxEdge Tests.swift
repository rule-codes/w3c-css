import Testing

@testable import W3C_CSS_Shared

enum `BoxEdge Tests` {}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - Main Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.paddingBox, "padding-box"),
            (W3C.CSS.BoxEdge.borderBox, "border-box"),
            (W3C.CSS.BoxEdge.marginBox, "margin-box"),
            (W3C.CSS.BoxEdge.fillBox, "fill-box"),
            (W3C.CSS.BoxEdge.strokeBox, "stroke-box"),
            (W3C.CSS.BoxEdge.viewBox, "view-box"),
        ])
        func `main box edge values render correctly`(
            boxEdge: W3C.CSS.BoxEdge,
            expected: String
        ) {
            #expect(boxEdge.description == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - Raw Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.borderBox, "border-box"),
            (W3C.CSS.BoxEdge.viewBox, "view-box"),
        ])
        func `main raw values are correct`(
            boxEdge: W3C.CSS.BoxEdge,
            expected: String
        ) {
            #expect(boxEdge.rawValue == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - RawValue Initialization` {
        @Test func `initializes from valid raw value`() {
            let contentBox = W3C.CSS.BoxEdge(rawValue: "content-box")
            #expect(contentBox == W3C.CSS.BoxEdge.contentBox)

            let borderBox = W3C.CSS.BoxEdge(rawValue: "border-box")
            #expect(borderBox == W3C.CSS.BoxEdge.borderBox)
        }

        @Test func `returns nil for invalid raw value`() {
            let invalid = W3C.CSS.BoxEdge(rawValue: "invalid-box")
            #expect(invalid == nil)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge.Visual - Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.Visual.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.Visual.paddingBox, "padding-box"),
            (W3C.CSS.BoxEdge.Visual.borderBox, "border-box"),
        ])
        func `visual box edge values render correctly`(
            boxEdge: W3C.CSS.BoxEdge.Visual,
            expected: String
        ) {
            #expect(boxEdge.description == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge.Layout - Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.Layout.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.Layout.paddingBox, "padding-box"),
            (W3C.CSS.BoxEdge.Layout.borderBox, "border-box"),
            (W3C.CSS.BoxEdge.Layout.marginBox, "margin-box"),
        ])
        func `layout box edge values render correctly`(
            boxEdge: W3C.CSS.BoxEdge.Layout,
            expected: String
        ) {
            #expect(boxEdge.description == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge.Paint - Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.Paint.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.Paint.paddingBox, "padding-box"),
            (W3C.CSS.BoxEdge.Paint.borderBox, "border-box"),
            (W3C.CSS.BoxEdge.Paint.fillBox, "fill-box"),
            (W3C.CSS.BoxEdge.Paint.strokeBox, "stroke-box"),
        ])
        func `paint box edge values render correctly`(
            boxEdge: W3C.CSS.BoxEdge.Paint,
            expected: String
        ) {
            #expect(boxEdge.description == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge.Coordinate - Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.Coordinate.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.Coordinate.paddingBox, "padding-box"),
            (W3C.CSS.BoxEdge.Coordinate.borderBox, "border-box"),
            (W3C.CSS.BoxEdge.Coordinate.fillBox, "fill-box"),
            (W3C.CSS.BoxEdge.Coordinate.strokeBox, "stroke-box"),
            (W3C.CSS.BoxEdge.Coordinate.viewBox, "view-box"),
        ])
        func `coordinate box edge values render correctly`(
            boxEdge: W3C.CSS.BoxEdge.Coordinate,
            expected: String
        ) {
            #expect(boxEdge.description == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge.Geometry - Values` {
        @Test(arguments: [
            (W3C.CSS.BoxEdge.Geometry.contentBox, "content-box"),
            (W3C.CSS.BoxEdge.Geometry.paddingBox, "padding-box"),
            (W3C.CSS.BoxEdge.Geometry.borderBox, "border-box"),
            (W3C.CSS.BoxEdge.Geometry.marginBox, "margin-box"),
            (W3C.CSS.BoxEdge.Geometry.fillBox, "fill-box"),
            (W3C.CSS.BoxEdge.Geometry.strokeBox, "stroke-box"),
            (W3C.CSS.BoxEdge.Geometry.viewBox, "view-box"),
        ])
        func `geometry box edge values render correctly`(
            boxEdge: W3C.CSS.BoxEdge.Geometry,
            expected: String
        ) {
            #expect(boxEdge.description == expected)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - Hashable Conformance` {
        @Test func `equal box edges are equal`() {
            let contentBox1 = W3C.CSS.BoxEdge.contentBox
            let contentBox2 = W3C.CSS.BoxEdge.contentBox
            #expect(contentBox1 == contentBox2)
        }

        @Test func `different box edges are not equal`() {
            let contentBox = W3C.CSS.BoxEdge.contentBox
            let borderBox = W3C.CSS.BoxEdge.borderBox
            #expect(contentBox != borderBox)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - Subtype Hashable Conformance` {
        @Test func `equal visual box edges are equal`() {
            let visualContentBox1 = W3C.CSS.BoxEdge.Visual.contentBox
            let visualContentBox2 = W3C.CSS.BoxEdge.Visual.contentBox
            #expect(visualContentBox1 == visualContentBox2)
        }

        @Test func `different visual box edges are not equal`() {
            let visualContentBox = W3C.CSS.BoxEdge.Visual.contentBox
            let visualBorderBox = W3C.CSS.BoxEdge.Visual.borderBox
            #expect(visualContentBox != visualBorderBox)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - Subtype RawValue Initialization` {
        @Test func `visual subtype initializes from raw value`() {
            let visualContentBox = W3C.CSS.BoxEdge.Visual(rawValue: "content-box")
            #expect(visualContentBox == W3C.CSS.BoxEdge.Visual.contentBox)
        }

        @Test func `layout subtype initializes from raw value`() {
            let layoutMarginBox = W3C.CSS.BoxEdge.Layout(rawValue: "margin-box")
            #expect(layoutMarginBox == W3C.CSS.BoxEdge.Layout.marginBox)
        }

        @Test func `paint subtype returns nil for invalid value`() {
            let invalidGeometry = W3C.CSS.BoxEdge.Paint(rawValue: "view-box")
            #expect(invalidGeometry == nil)
        }
    }
}

extension `BoxEdge Tests` {
    @Suite
    struct `BoxEdge - Edge Cases` {
        @Test func `all main box edge types are distinct`() {
            let allBoxEdges: [W3C.CSS.BoxEdge] = [
                .contentBox, .paddingBox, .borderBox,
                .marginBox, .fillBox, .strokeBox, .viewBox,
            ]
            let uniqueDescriptions = Set(allBoxEdges.map { $0.description })
            #expect(uniqueDescriptions.count == allBoxEdges.count)
        }

        @Test func `svg-specific box edges exist`() {
            #expect(W3C.CSS.BoxEdge.fillBox.description == "fill-box")
            #expect(W3C.CSS.BoxEdge.strokeBox.description == "stroke-box")
            #expect(W3C.CSS.BoxEdge.viewBox.description == "view-box")
        }

        @Test func `common box edges exist in all subtypes`() {
            #expect(W3C.CSS.BoxEdge.contentBox.description == "content-box")
            #expect(W3C.CSS.BoxEdge.Visual.contentBox.description == "content-box")
            #expect(W3C.CSS.BoxEdge.Layout.contentBox.description == "content-box")
            #expect(W3C.CSS.BoxEdge.Paint.contentBox.description == "content-box")
            #expect(W3C.CSS.BoxEdge.Coordinate.contentBox.description == "content-box")
            #expect(W3C.CSS.BoxEdge.Geometry.contentBox.description == "content-box")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `BoxEdge - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `box edge access 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.BoxEdge.contentBox
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `box edge raw value initialization 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.BoxEdge(rawValue: "border-box")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `box edge comparison 100K times`() {
            let boxEdge1 = W3C.CSS.BoxEdge.contentBox
            for _ in 0..<100_000 {
                _ = W3C.CSS.BoxEdge.borderBox == boxEdge1
            }
        }
    }
}
