import Cardinal
import Testing
import W3C_CSS
import W3C_CSS_Paged
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Orphans {
    @Suite struct Text {
        @Test func `orphans is a positive integer`() {
            let literal: W3C.CSS.Orphans = 3
            let zero: W3C.CSS.Orphans = 0
            let count: Cardinal = 4
            let none: Cardinal = 0
            #expect(literal.description == "3")
            #expect(zero.description == "1")
            #expect(W3C.CSS.Orphans.lines(count).description == "4")
            #expect(W3C.CSS.Orphans.lines(none).description == "1")
            #expect(W3C.CSS.Orphans.value(-2).description == "1")
            #expect(W3C.CSS.Orphans.defaultValue.declaration.description == "orphans:2")
            #expect(W3C.CSS.Orphans.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.Widows {
    @Suite struct Text {
        @Test func `widows is a positive integer`() {
            let literal: W3C.CSS.Widows = 3
            let zero: W3C.CSS.Widows = 0
            #expect(literal.description == "3")
            #expect(zero.description == "1")
            #expect(W3C.CSS.Widows.integer(-2).description == "1")
            #expect(W3C.CSS.Widows.global(.initial).description == "initial")
        }
    }
}

extension W3C.CSS.PageBreakAfter {
    @Suite struct Text {
        @Test func `page-break-after values are written as CSS names them`() {
            #expect(W3C.CSS.PageBreakAfter.auto.description == "auto")
            #expect(W3C.CSS.PageBreakAfter.always.description == "always")
            #expect(W3C.CSS.PageBreakAfter.avoid.description == "avoid")
            #expect(W3C.CSS.PageBreakAfter.left.description == "left")
            #expect(W3C.CSS.PageBreakAfter.right.description == "right")
            #expect(W3C.CSS.PageBreakAfter.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.PageBreakBefore {
    @Suite struct Text {
        @Test func `page-break-before values are written as CSS names them`() {
            #expect(W3C.CSS.PageBreakBefore.auto.description == "auto")
            #expect(W3C.CSS.PageBreakBefore.always.description == "always")
            #expect(W3C.CSS.PageBreakBefore.avoid.description == "avoid")
            #expect(W3C.CSS.PageBreakBefore.left.description == "left")
            #expect(W3C.CSS.PageBreakBefore.right.description == "right")
            #expect(W3C.CSS.PageBreakBefore.global(.revert).description == "revert")
        }
    }
}

extension W3C.CSS.PageBreakInside {
    @Suite struct Text {
        @Test func `page-break-inside is auto or avoid`() {
            #expect(W3C.CSS.PageBreakInside.auto.description == "auto")
            #expect(W3C.CSS.PageBreakInside.avoid.description == "avoid")
            #expect(W3C.CSS.PageBreakInside.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.Page.Size {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.Page.Size.a3, "A3"),
                (W3C.CSS.Page.Size.a4, "A4"),
                (W3C.CSS.Page.Size.a5, "A5"),
                (W3C.CSS.Page.Size.b4, "B4"),
                (W3C.CSS.Page.Size.b5, "B5"),
                (W3C.CSS.Page.Size.letter, "letter"),
                (W3C.CSS.Page.Size.legal, "legal"),
                (W3C.CSS.Page.Size.ledger, "ledger"),
                (W3C.CSS.Page.Size.auto, "auto"),
                (W3C.CSS.Page.Size.custom(width: .px(100), height: .px(200)), "100px 200px"),
            ]
        )
        func `a page size is written as CSS names it`(value: W3C.CSS.Page.Size, expected: String) {
            #expect(value.description == expected)
            #expect(value.rawValue == expected)
        }
    }
}

extension W3C.CSS.Page {
    @Suite struct Text {
        @Test func `a page without descriptors keeps its selector`() {
            #expect(W3C.CSS.Page.all.descriptors.isEmpty)
            #expect(W3C.CSS.Page.all.prelude.isEmpty)
            #expect(W3C.CSS.Page.all.description == "@page { }")
            #expect(W3C.CSS.Page.first.description == "@page :first { }")
        }

        @Test func `a named page takes its name as an identifier`() {
            let page = W3C.CSS.Page.named("chapter")
            #expect(page.prelude == "chapter")
            #expect(page.description == "@page chapter { }")
        }

        @Test func `size takes a page size and an orientation`() {
            let dimensions = W3C.CSS.Page.Size.custom(width: .px(100), height: .px(200))
            #expect(W3C.CSS.Page.all.size(.a4).description == "@page { size: A4; }")
            #expect(W3C.CSS.Page.all.size(.a4, .landscape).description == "@page { size: A4 landscape; }")
            #expect(W3C.CSS.Page.all.size(.auto, .portrait).description == "@page { size: portrait; }")
            #expect(W3C.CSS.Page.all.size(dimensions, .landscape).description == "@page { size: 100px 200px; }")
        }

        @Test func `margin takes one value or four`() {
            #expect(W3C.CSS.Page.all.margin(.px(10)).description == "@page { margin: 10px; }")
            let page = W3C.CSS.Page.left.margin(top: .px(1), right: .px(2), bottom: .px(3), left: .px(4))
            #expect(page.description == "@page :left { margin: 1px 2px 3px 4px; }")
        }

        @Test func `each side has its own margin descriptor`() {
            let page = W3C.CSS.Page.right
                .marginTop(.px(1))
                .marginRight(.px(2))
                .marginBottom(.px(3))
                .marginLeft(.px(4))
            #expect(page.description == "@page :right { margin-top: 1px; margin-right: 2px; margin-bottom: 3px; margin-left: 4px; }")
        }

        @Test func `page-orientation is upright or a quarter turn`() {
            #expect(W3C.CSS.Page.blank.pageOrientation(.upright).description == "@page :blank { page-orientation: upright; }")
            #expect(W3C.CSS.Page.all.pageOrientation(.rotateLeft).description == "@page { page-orientation: rotate-left; }")
            #expect(W3C.CSS.Page.all.pageOrientation(.rotateRight).description == "@page { page-orientation: rotate-right; }")
        }
    }
}
