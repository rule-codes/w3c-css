import Testing
import W3C_CSS
import W3C_CSS_Alignment

extension W3C.CSS.JustifyContent {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.JustifyContent.normal, "normal"),
                (W3C.CSS.JustifyContent.spaceBetween, "space-between"),
                (W3C.CSS.JustifyContent.spaceAround, "space-around"),
                (W3C.CSS.JustifyContent.spaceEvenly, "space-evenly"),
                (W3C.CSS.JustifyContent.stretch, "stretch"),
                (W3C.CSS.JustifyContent.center, "center"),
                (W3C.CSS.JustifyContent.start, "start"),
                (W3C.CSS.JustifyContent.end, "end"),
                (W3C.CSS.JustifyContent.left, "left"),
                (W3C.CSS.JustifyContent.right, "right"),
                (W3C.CSS.JustifyContent.global(.inherit), "inherit"),
            ]
        )
        func `keywords are written as CSS names them`(value: W3C.CSS.JustifyContent, expected: String) {
            #expect(value.description == expected)
        }

        @Test func `an overflow position comes before the content position`() {
            #expect(W3C.CSS.JustifyContent.center(overflowPosition: .safe).description == "safe center")
            #expect(W3C.CSS.JustifyContent.start(overflowPosition: .unsafe).description == "unsafe start")
            #expect(W3C.CSS.JustifyContent.end(overflowPosition: .safe).description == "safe end")
            #expect(W3C.CSS.JustifyContent.flexStart(overflowPosition: nil).description == "flex-start")
            #expect(W3C.CSS.JustifyContent.flexStart(overflowPosition: .safe).description == "safe flex-start")
            #expect(W3C.CSS.JustifyContent.flexEnd(overflowPosition: nil).description == "flex-end")
            #expect(W3C.CSS.JustifyContent.flexEnd(overflowPosition: .unsafe).description == "unsafe flex-end")
            #expect(W3C.CSS.JustifyContent.safe(.left).description == "safe left")
            #expect(W3C.CSS.JustifyContent.unsafe(.right).description == "unsafe right")
        }

        @Test func `the declaration names justify-content`() {
            #expect(W3C.CSS.JustifyContent.spaceBetween.declaration.description == "justify-content:space-between")
        }
    }
}

extension W3C.CSS.JustifyItems {
    @Suite struct Text {
        @Test func `legacy is written with its position`() {
            #expect(W3C.CSS.JustifyItems.legacyCenter().description == "legacy center")
            #expect(W3C.CSS.JustifyItems.legacyLeft().description == "legacy left")
            #expect(W3C.CSS.JustifyItems.legacyRight().description == "legacy right")
            #expect(W3C.CSS.JustifyItems.legacy(nil).description == "legacy")
        }

        @Test func `the other values are written as CSS names them`() {
            #expect(W3C.CSS.JustifyItems.normal.description == "normal")
            #expect(W3C.CSS.JustifyItems.stretch.description == "stretch")
            #expect(W3C.CSS.JustifyItems.lastBaseline.description == "last baseline")
            #expect(W3C.CSS.JustifyItems.selfStart.description == "self-start")
            #expect(W3C.CSS.JustifyItems.safe(.flexEnd).description == "safe flex-end")
            #expect(W3C.CSS.JustifyItems.left.description == "left")
            #expect(W3C.CSS.JustifyItems.right.description == "right")
            #expect(W3C.CSS.JustifyItems.anchorCenter.description == "anchor-center")
            #expect(W3C.CSS.JustifyItems.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.JustifySelf {
    @Suite struct Text {
        @Test func `each form is written as CSS names it`() {
            #expect(W3C.CSS.JustifySelf.auto.description == "auto")
            #expect(W3C.CSS.JustifySelf.normal.description == "normal")
            #expect(W3C.CSS.JustifySelf.stretch.description == "stretch")
            #expect(W3C.CSS.JustifySelf.firstBaseline.description == "first baseline")
            #expect(W3C.CSS.JustifySelf.center.description == "center")
            #expect(W3C.CSS.JustifySelf.unsafe(.selfEnd).description == "unsafe self-end")
            #expect(W3C.CSS.JustifySelf.left.description == "left")
            #expect(W3C.CSS.JustifySelf.right.description == "right")
            #expect(W3C.CSS.JustifySelf.anchorCenter.description == "anchor-center")
            #expect(W3C.CSS.JustifySelf.global(.revert).description == "revert")
        }
    }
}
