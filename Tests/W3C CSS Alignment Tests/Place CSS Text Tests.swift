import Testing
import W3C_CSS
import W3C_CSS_Alignment

extension W3C.CSS.PlaceContent {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.PlaceContent.normal, "normal"),
                (W3C.CSS.PlaceContent.stretch, "stretch"),
                (W3C.CSS.PlaceContent.spaceBetween, "space-between"),
                (W3C.CSS.PlaceContent.spaceAround, "space-around"),
                (W3C.CSS.PlaceContent.spaceEvenly, "space-evenly"),
                (W3C.CSS.PlaceContent.center, "center"),
                (W3C.CSS.PlaceContent.start, "start"),
                (W3C.CSS.PlaceContent.end, "end"),
                (W3C.CSS.PlaceContent.flexStart, "flex-start"),
                (W3C.CSS.PlaceContent.flexEnd, "flex-end"),
            ]
        )
        func `one value is written once`(value: W3C.CSS.PlaceContent, expected: String) {
            #expect(value.description == expected)
        }

        @Test func `baseline and overflow positions are written in order`() {
            #expect(W3C.CSS.PlaceContent.baseline(.baseline).description == "baseline")
            #expect(W3C.CSS.PlaceContent.baseline(.lastBaseline).description == "last baseline")
            #expect(W3C.CSS.PlaceContent.safe(.center).description == "safe center")
            #expect(W3C.CSS.PlaceContent.unsafe(.flexEnd).description == "unsafe flex-end")
        }

        @Test func `two values are align-content then justify-content`() {
            #expect(W3C.CSS.PlaceContent.combined(.center, .spaceBetween).description == "center space-between")
            #expect(W3C.CSS.PlaceContent.global(.initial).description == "initial")
            #expect(W3C.CSS.PlaceContent.center.declaration.description == "place-content:center")
        }
    }
}

extension W3C.CSS.PlaceItems {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.PlaceItems.normal, "normal"),
                (W3C.CSS.PlaceItems.stretch, "stretch"),
                (W3C.CSS.PlaceItems.baseline, "baseline"),
                (W3C.CSS.PlaceItems.firstBaseline, "first baseline"),
                (W3C.CSS.PlaceItems.lastBaseline, "last baseline"),
                (W3C.CSS.PlaceItems.center, "center"),
                (W3C.CSS.PlaceItems.start, "start"),
                (W3C.CSS.PlaceItems.end, "end"),
                (W3C.CSS.PlaceItems.selfStart, "self-start"),
                (W3C.CSS.PlaceItems.selfEnd, "self-end"),
                (W3C.CSS.PlaceItems.flexStart, "flex-start"),
                (W3C.CSS.PlaceItems.flexEnd, "flex-end"),
                (W3C.CSS.PlaceItems.anchorCenter, "anchor-center"),
            ]
        )
        func `one value is written once`(value: W3C.CSS.PlaceItems, expected: String) {
            #expect(value.description == expected)
        }

        @Test func `overflow positions and pairs are written in order`() {
            #expect(W3C.CSS.PlaceItems.safe(.center).description == "safe center")
            #expect(W3C.CSS.PlaceItems.unsafe(.selfStart).description == "unsafe self-start")
            #expect(W3C.CSS.PlaceItems.combined(.stretch, .center).description == "stretch center")
            #expect(W3C.CSS.PlaceItems.global(.revertLayer).description == "revert-layer")
            #expect(W3C.CSS.PlaceItems.center.declaration.description == "place-items:center")
        }
    }
}

extension W3C.CSS.PlaceSelf {
    @Suite struct Text {
        @Test func `keyword constructors are written as CSS names them`() {
            #expect(W3C.CSS.PlaceSelf.auto().description == "auto")
            #expect(W3C.CSS.PlaceSelf.normal().description == "normal")
            #expect(W3C.CSS.PlaceSelf.stretch().description == "stretch")
            #expect(W3C.CSS.PlaceSelf.baseline().description == "baseline")
            #expect(W3C.CSS.PlaceSelf.firstBaseline().description == "first baseline")
            #expect(W3C.CSS.PlaceSelf.lastBaseline().description == "last baseline")
            #expect(W3C.CSS.PlaceSelf.anchorCenter().description == "anchor-center")
        }

        @Test func `positions and pairs are written in order`() {
            #expect(W3C.CSS.PlaceSelf.position(nil, .end).description == "end")
            #expect(W3C.CSS.PlaceSelf.position(.safe, .center).description == "safe center")
            #expect(W3C.CSS.PlaceSelf.combined(.auto, .center).description == "auto center")
            #expect(W3C.CSS.PlaceSelf.global(.inherit).description == "inherit")
            #expect(W3C.CSS.PlaceSelf.stretch().declaration.description == "place-self:stretch")
        }
    }
}
