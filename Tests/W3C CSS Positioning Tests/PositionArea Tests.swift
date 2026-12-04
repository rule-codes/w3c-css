import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Positioning

enum `PositionArea Tests` {}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - None` {
        @Test func `none value renders correctly`() {
            #expect(W3C.CSS.PositionArea.none.description == "none")
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Single Keywords` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.single(.center), "center"),
            (W3C.CSS.PositionArea.single(.top), "top"),
            (W3C.CSS.PositionArea.single(.bottom), "bottom"),
            (W3C.CSS.PositionArea.single(.left), "left"),
            (W3C.CSS.PositionArea.single(.right), "right"),
            (W3C.CSS.PositionArea.single(.spanAll), "span-all"),
            (W3C.CSS.PositionArea.single(.start), "start"),
            (W3C.CSS.PositionArea.single(.end), "end"),
            (W3C.CSS.PositionArea.single(.blockStart), "block-start"),
            (W3C.CSS.PositionArea.single(.blockEnd), "block-end"),
            (W3C.CSS.PositionArea.single(.inlineStart), "inline-start"),
            (W3C.CSS.PositionArea.single(.inlineEnd), "inline-end"),
        ])
        func `single keyword values render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Physical Pairs` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.physical(.top, .left), "top left"),
            (W3C.CSS.PositionArea.physical(.top, .center), "top center"),
            (W3C.CSS.PositionArea.physical(.top, .right), "top right"),
            (W3C.CSS.PositionArea.physical(.bottom, .left), "bottom left"),
            (W3C.CSS.PositionArea.physical(.bottom, .right), "bottom right"),
            (W3C.CSS.PositionArea.physical(.center, .center), "center center"),
            (W3C.CSS.PositionArea.physical(.top, .spanAll), "top span-all"),
            (W3C.CSS.PositionArea.physical(.spanAll, .left), "span-all left"),
            (W3C.CSS.PositionArea.physical(.spanTop, .spanLeft), "span-top span-left"),
        ])
        func `physical pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Physical X/Y Coordinates` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.physical(.yStart, .xStart), "y-start x-start"),
            (W3C.CSS.PositionArea.physical(.yEnd, .xEnd), "y-end x-end"),
            (W3C.CSS.PositionArea.physical(.yStart, .xEnd), "y-start x-end"),
            (W3C.CSS.PositionArea.physical(.center, .xStart), "center x-start"),
            (W3C.CSS.PositionArea.physical(.yStart, .center), "y-start center"),
            (W3C.CSS.PositionArea.physical(.spanYStart, .spanXStart), "span-y-start span-x-start"),
        ])
        func `physical coordinate pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Physical Self Coordinates` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.physical(.ySelfStart, .xSelfStart), "y-self-start x-self-start"),
            (W3C.CSS.PositionArea.physical(.ySelfEnd, .xSelfEnd), "y-self-end x-self-end"),
            (
                W3C.CSS.PositionArea.physical(.spanYSelfStart, .spanXSelfStart),
                "span-y-self-start span-x-self-start"
            ),
        ])
        func `physical self coordinate pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Logical Pairs` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.logical(.blockStart, .inlineStart), "block-start inline-start"),
            (W3C.CSS.PositionArea.logical(.blockStart, .inlineEnd), "block-start inline-end"),
            (W3C.CSS.PositionArea.logical(.blockEnd, .inlineStart), "block-end inline-start"),
            (W3C.CSS.PositionArea.logical(.blockEnd, .inlineEnd), "block-end inline-end"),
            (W3C.CSS.PositionArea.logical(.center, .center), "center center"),
            (W3C.CSS.PositionArea.logical(.blockStart, .spanAll), "block-start span-all"),
            (
                W3C.CSS.PositionArea.logical(.spanBlockStart, .spanInlineStart),
                "span-block-start span-inline-start"
            ),
        ])
        func `logical pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Self-Logical Pairs` {
        @Test(arguments: [
            (
                W3C.CSS.PositionArea.selfLogical(.selfBlockStart, .selfInlineStart),
                "self-block-start self-inline-start"
            ),
            (
                W3C.CSS.PositionArea.selfLogical(.selfBlockStart, .selfInlineEnd),
                "self-block-start self-inline-end"
            ),
            (
                W3C.CSS.PositionArea.selfLogical(.selfBlockEnd, .selfInlineStart),
                "self-block-end self-inline-start"
            ),
            (W3C.CSS.PositionArea.selfLogical(.selfBlockEnd, .selfInlineEnd), "self-block-end self-inline-end"),
            (W3C.CSS.PositionArea.selfLogical(.center, .center), "center center"),
            (W3C.CSS.PositionArea.selfLogical(.selfBlockStart, .spanAll), "self-block-start span-all"),
        ])
        func `self-logical pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - StartEnd Pairs` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.startEnd(.start, .start), "start start"),
            (W3C.CSS.PositionArea.startEnd(.start, .end), "start end"),
            (W3C.CSS.PositionArea.startEnd(.end, .start), "end start"),
            (W3C.CSS.PositionArea.startEnd(.end, .end), "end end"),
            (W3C.CSS.PositionArea.startEnd(.center, .center), "center center"),
            (W3C.CSS.PositionArea.startEnd(.start, .spanAll), "start span-all"),
            (W3C.CSS.PositionArea.startEnd(.spanStart, .spanEnd), "span-start span-end"),
        ])
        func `start-end pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - SelfStartEnd Pairs` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.selfStartEnd(.selfStart, .selfStart), "self-start self-start"),
            (W3C.CSS.PositionArea.selfStartEnd(.selfStart, .selfEnd), "self-start self-end"),
            (W3C.CSS.PositionArea.selfStartEnd(.selfEnd, .selfStart), "self-end self-start"),
            (W3C.CSS.PositionArea.selfStartEnd(.selfEnd, .selfEnd), "self-end self-end"),
            (W3C.CSS.PositionArea.selfStartEnd(.center, .center), "center center"),
            (W3C.CSS.PositionArea.selfStartEnd(.selfStart, .spanAll), "self-start span-all"),
        ])
        func `self-start-end pairs render correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Vertical and Horizontal` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.vertical(.top, .left), "top left"),
            (W3C.CSS.PositionArea.vertical(.top, .right), "top right"),
            (W3C.CSS.PositionArea.vertical(.bottom, .left), "bottom left"),
            (W3C.CSS.PositionArea.vertical(.bottom, .right), "bottom right"),
            (W3C.CSS.PositionArea.vertical(.center, .center), "center center"),
            (W3C.CSS.PositionArea.vertical(.top, .spanAll), "top span-all"),
            (W3C.CSS.PositionArea.vertical(.spanTop, .spanLeft), "span-top span-left"),
            (W3C.CSS.PositionArea.vertical(.yStart, .xStart), "y-start x-start"),
            (W3C.CSS.PositionArea.vertical(.yEnd, .xEnd), "y-end x-end"),
        ])
        func `vertical and horizontal convenience method renders correctly`(
            area: W3C.CSS.PositionArea,
            expected: String
        ) {
            #expect(area.description == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Physical Enum Raw Values` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.Physical.top, "top"),
            (W3C.CSS.PositionArea.Physical.center, "center"),
            (W3C.CSS.PositionArea.Physical.bottom, "bottom"),
            (W3C.CSS.PositionArea.Physical.left, "left"),
            (W3C.CSS.PositionArea.Physical.right, "right"),
            (W3C.CSS.PositionArea.Physical.spanLeft, "span-left"),
            (W3C.CSS.PositionArea.Physical.spanRight, "span-right"),
            (W3C.CSS.PositionArea.Physical.spanTop, "span-top"),
            (W3C.CSS.PositionArea.Physical.spanBottom, "span-bottom"),
            (W3C.CSS.PositionArea.Physical.spanAll, "span-all"),
            (W3C.CSS.PositionArea.Physical.xStart, "x-start"),
            (W3C.CSS.PositionArea.Physical.xEnd, "x-end"),
            (W3C.CSS.PositionArea.Physical.yStart, "y-start"),
            (W3C.CSS.PositionArea.Physical.yEnd, "y-end"),
            (W3C.CSS.PositionArea.Physical.spanXStart, "span-x-start"),
            (W3C.CSS.PositionArea.Physical.spanXEnd, "span-x-end"),
            (W3C.CSS.PositionArea.Physical.spanYStart, "span-y-start"),
            (W3C.CSS.PositionArea.Physical.spanYEnd, "span-y-end"),
            (W3C.CSS.PositionArea.Physical.xSelfStart, "x-self-start"),
            (W3C.CSS.PositionArea.Physical.xSelfEnd, "x-self-end"),
            (W3C.CSS.PositionArea.Physical.ySelfStart, "y-self-start"),
            (W3C.CSS.PositionArea.Physical.ySelfEnd, "y-self-end"),
            (W3C.CSS.PositionArea.Physical.spanXSelfStart, "span-x-self-start"),
            (W3C.CSS.PositionArea.Physical.spanXSelfEnd, "span-x-self-end"),
            (W3C.CSS.PositionArea.Physical.spanYSelfStart, "span-y-self-start"),
            (W3C.CSS.PositionArea.Physical.spanYSelfEnd, "span-y-self-end"),
        ])
        func `physical enum values have correct raw values`(
            value: W3C.CSS.PositionArea.Physical,
            expected: String
        ) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Logical Enum Raw Values` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.Logical.blockStart, "block-start"),
            (W3C.CSS.PositionArea.Logical.center, "center"),
            (W3C.CSS.PositionArea.Logical.blockEnd, "block-end"),
            (W3C.CSS.PositionArea.Logical.spanBlockStart, "span-block-start"),
            (W3C.CSS.PositionArea.Logical.spanBlockEnd, "span-block-end"),
            (W3C.CSS.PositionArea.Logical.inlineStart, "inline-start"),
            (W3C.CSS.PositionArea.Logical.inlineEnd, "inline-end"),
            (W3C.CSS.PositionArea.Logical.spanInlineStart, "span-inline-start"),
            (W3C.CSS.PositionArea.Logical.spanInlineEnd, "span-inline-end"),
            (W3C.CSS.PositionArea.Logical.spanAll, "span-all"),
        ])
        func `logical enum values have correct raw values`(
            value: W3C.CSS.PositionArea.Logical,
            expected: String
        ) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - SelfLogical Enum Raw Values` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.SelfLogical.selfBlockStart, "self-block-start"),
            (W3C.CSS.PositionArea.SelfLogical.center, "center"),
            (W3C.CSS.PositionArea.SelfLogical.selfBlockEnd, "self-block-end"),
            (W3C.CSS.PositionArea.SelfLogical.spanSelfBlockStart, "span-self-block-start"),
            (W3C.CSS.PositionArea.SelfLogical.spanSelfBlockEnd, "span-self-block-end"),
            (W3C.CSS.PositionArea.SelfLogical.selfInlineStart, "self-inline-start"),
            (W3C.CSS.PositionArea.SelfLogical.selfInlineEnd, "self-inline-end"),
            (W3C.CSS.PositionArea.SelfLogical.spanSelfInlineStart, "span-self-inline-start"),
            (W3C.CSS.PositionArea.SelfLogical.spanSelfInlineEnd, "span-self-inline-end"),
            (W3C.CSS.PositionArea.SelfLogical.spanAll, "span-all"),
        ])
        func `self-logical enum values have correct raw values`(
            value: W3C.CSS.PositionArea.SelfLogical,
            expected: String
        ) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - StartEnd Enum Raw Values` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.StartEnd.start, "start"),
            (W3C.CSS.PositionArea.StartEnd.center, "center"),
            (W3C.CSS.PositionArea.StartEnd.end, "end"),
            (W3C.CSS.PositionArea.StartEnd.spanStart, "span-start"),
            (W3C.CSS.PositionArea.StartEnd.spanEnd, "span-end"),
            (W3C.CSS.PositionArea.StartEnd.spanAll, "span-all"),
        ])
        func `start-end enum values have correct raw values`(
            value: W3C.CSS.PositionArea.StartEnd,
            expected: String
        ) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - SelfStartEnd Enum Raw Values` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.SelfStartEnd.selfStart, "self-start"),
            (W3C.CSS.PositionArea.SelfStartEnd.center, "center"),
            (W3C.CSS.PositionArea.SelfStartEnd.selfEnd, "self-end"),
            (W3C.CSS.PositionArea.SelfStartEnd.spanSelfStart, "span-self-start"),
            (W3C.CSS.PositionArea.SelfStartEnd.spanSelfEnd, "span-self-end"),
            (W3C.CSS.PositionArea.SelfStartEnd.spanAll, "span-all"),
        ])
        func `self-start-end enum values have correct raw values`(
            value: W3C.CSS.PositionArea.SelfStartEnd,
            expected: String
        ) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - AreaKeyword Enum Raw Values` {
        @Test(arguments: [
            (W3C.CSS.PositionArea.AreaKeyword.top, "top"),
            (W3C.CSS.PositionArea.AreaKeyword.bottom, "bottom"),
            (W3C.CSS.PositionArea.AreaKeyword.left, "left"),
            (W3C.CSS.PositionArea.AreaKeyword.right, "right"),
            (W3C.CSS.PositionArea.AreaKeyword.blockStart, "block-start"),
            (W3C.CSS.PositionArea.AreaKeyword.blockEnd, "block-end"),
            (W3C.CSS.PositionArea.AreaKeyword.inlineStart, "inline-start"),
            (W3C.CSS.PositionArea.AreaKeyword.inlineEnd, "inline-end"),
            (W3C.CSS.PositionArea.AreaKeyword.selfBlockStart, "self-block-start"),
            (W3C.CSS.PositionArea.AreaKeyword.selfBlockEnd, "self-block-end"),
            (W3C.CSS.PositionArea.AreaKeyword.selfInlineStart, "self-inline-start"),
            (W3C.CSS.PositionArea.AreaKeyword.selfInlineEnd, "self-inline-end"),
            (W3C.CSS.PositionArea.AreaKeyword.start, "start"),
            (W3C.CSS.PositionArea.AreaKeyword.end, "end"),
            (W3C.CSS.PositionArea.AreaKeyword.selfStart, "self-start"),
            (W3C.CSS.PositionArea.AreaKeyword.selfEnd, "self-end"),
            (W3C.CSS.PositionArea.AreaKeyword.center, "center"),
            (W3C.CSS.PositionArea.AreaKeyword.spanAll, "span-all"),
        ])
        func `area keyword enum values have correct raw values`(
            value: W3C.CSS.PositionArea.AreaKeyword,
            expected: String
        ) {
            #expect(value.rawValue == expected)
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Hashable Conformance` {
        @Test func `equal position areas are equal`() {
            #expect(W3C.CSS.PositionArea.single(.center) == W3C.CSS.PositionArea.single(.center))
            #expect(W3C.CSS.PositionArea.physical(.top, .left) == W3C.CSS.PositionArea.physical(.top, .left))
            #expect(W3C.CSS.PositionArea.none == W3C.CSS.PositionArea.none)
        }

        @Test func `equal physical position areas are equal`() {
            #expect(W3C.CSS.PositionArea.physical(.top, .left) == W3C.CSS.PositionArea.physical(.top, .left))
            #expect(W3C.CSS.PositionArea.physical(.bottom, .right) == W3C.CSS.PositionArea.physical(.bottom, .right))
        }

        @Test func `different position areas are not equal`() {
            #expect(W3C.CSS.PositionArea.single(.top) != W3C.CSS.PositionArea.single(.bottom))
            #expect(W3C.CSS.PositionArea.physical(.top, .left) != W3C.CSS.PositionArea.physical(.top, .right))
            #expect(W3C.CSS.PositionArea.none != W3C.CSS.PositionArea.single(.center))
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - CSS Property Usage` {
        @Test func `position area renders correctly in position-area property`() {
            let positionArea = "position-area: \(W3C.CSS.PositionArea.single(.center))"
            #expect(positionArea == "position-area: center")
        }

        @Test func `position area renders correctly with physical pair`() {
            let positionAreaTopRight = "position-area: \(W3C.CSS.PositionArea.physical(.top, .right))"
            #expect(positionAreaTopRight == "position-area: top right")
        }

        @Test func `position area renders correctly with logical value`() {
            let positionAreaLogical =
                "position-area: \(W3C.CSS.PositionArea.logical(.blockStart, .inlineStart))"
            #expect(positionAreaLogical == "position-area: block-start inline-start")
        }

        @Test func `position area renders correctly with vertical and horizontal`() {
            let positionAreaVertical = "position-area: \(W3C.CSS.PositionArea.vertical(.top, .left))"
            #expect(positionAreaVertical == "position-area: top left")
        }
    }
}

extension `PositionArea Tests` {
    @Suite
    struct `PositionArea - Edge Cases` {
        @Test func `span values render correctly`() {
            #expect(W3C.CSS.PositionArea.single(.spanAll).description == "span-all")
            #expect(W3C.CSS.PositionArea.physical(.spanTop, .spanAll).description == "span-top span-all")
            #expect(
                W3C.CSS.PositionArea.physical(.spanYStart, .spanXStart).description
                    == "span-y-start span-x-start"
            )
        }

        @Test func `self values render correctly`() {
            #expect(W3C.CSS.PositionArea.single(.selfStart).description == "self-start")
            #expect(W3C.CSS.PositionArea.single(.selfEnd).description == "self-end")
            #expect(
                W3C.CSS.PositionArea.selfLogical(.selfBlockStart, .selfInlineStart).description
                    == "self-block-start self-inline-start"
            )
            #expect(
                W3C.CSS.PositionArea.physical(.xSelfStart, .ySelfStart).description
                    == "x-self-start y-self-start"
            )
        }

        @Test func `mixed coordinate pairs`() {
            #expect(W3C.CSS.PositionArea.physical(.xStart, .yEnd).description == "x-start y-end")
            #expect(W3C.CSS.PositionArea.physical(.center, .spanYStart).description == "center span-y-start")
        }

        @Test func `center can appear in different contexts`() {
            #expect(W3C.CSS.PositionArea.single(.center).description == "center")
            #expect(W3C.CSS.PositionArea.physical(.center, .center).description == "center center")
            #expect(W3C.CSS.PositionArea.logical(.center, .center).description == "center center")
            #expect(W3C.CSS.PositionArea.selfLogical(.center, .center).description == "center center")
            #expect(W3C.CSS.PositionArea.startEnd(.center, .center).description == "center center")
            #expect(W3C.CSS.PositionArea.selfStartEnd(.center, .center).description == "center center")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `PositionArea - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `position area physical creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.PositionArea.physical(.center, .center)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `position area logical creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.PositionArea.logical(.blockStart, .inlineStart)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `position area single keyword creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.PositionArea.single(.center)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `position area comparison 100K times`() {
            let area1 = W3C.CSS.PositionArea.single(.center)
            for _ in 0..<100_000 {
                _ = W3C.CSS.PositionArea.physical(.top, .left) == area1
            }
        }
    }
}
