import Cardinal
import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Multicolumn
import W3C_CSS_Values

extension W3C.CSS.BreakAfter {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.BreakAfter.auto, "auto"),
                (W3C.CSS.BreakAfter.avoid, "avoid"),
                (W3C.CSS.BreakAfter.always, "always"),
                (W3C.CSS.BreakAfter.all, "all"),
                (W3C.CSS.BreakAfter.avoidPage, "avoid-page"),
                (W3C.CSS.BreakAfter.page, "page"),
                (W3C.CSS.BreakAfter.left, "left"),
                (W3C.CSS.BreakAfter.right, "right"),
                (W3C.CSS.BreakAfter.recto, "recto"),
                (W3C.CSS.BreakAfter.verso, "verso"),
                (W3C.CSS.BreakAfter.avoidColumn, "avoid-column"),
                (W3C.CSS.BreakAfter.column, "column"),
                (W3C.CSS.BreakAfter.avoidRegion, "avoid-region"),
                (W3C.CSS.BreakAfter.region, "region"),
                (W3C.CSS.BreakAfter.global(.inherit), "inherit"),
            ]
        )
        func `break-after values are written as CSS names them`(value: W3C.CSS.BreakAfter, expected: String) {
            #expect(value.description == expected)
        }
    }
}

extension W3C.CSS.BreakBefore {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.BreakBefore.auto, "auto"),
                (W3C.CSS.BreakBefore.avoid, "avoid"),
                (W3C.CSS.BreakBefore.always, "always"),
                (W3C.CSS.BreakBefore.all, "all"),
                (W3C.CSS.BreakBefore.avoidPage, "avoid-page"),
                (W3C.CSS.BreakBefore.page, "page"),
                (W3C.CSS.BreakBefore.left, "left"),
                (W3C.CSS.BreakBefore.right, "right"),
                (W3C.CSS.BreakBefore.recto, "recto"),
                (W3C.CSS.BreakBefore.verso, "verso"),
                (W3C.CSS.BreakBefore.avoidColumn, "avoid-column"),
                (W3C.CSS.BreakBefore.column, "column"),
                (W3C.CSS.BreakBefore.avoidRegion, "avoid-region"),
                (W3C.CSS.BreakBefore.region, "region"),
                (W3C.CSS.BreakBefore.global(.initial), "initial"),
            ]
        )
        func `break-before values are written as CSS names them`(value: W3C.CSS.BreakBefore, expected: String) {
            #expect(value.description == expected)
        }
    }
}

extension W3C.CSS.BreakInside {
    @Suite struct Text {
        @Test(
            arguments: [
                (W3C.CSS.BreakInside.auto, "auto"),
                (W3C.CSS.BreakInside.avoid, "avoid"),
                (W3C.CSS.BreakInside.avoidPage, "avoid-page"),
                (W3C.CSS.BreakInside.avoidColumn, "avoid-column"),
                (W3C.CSS.BreakInside.avoidRegion, "avoid-region"),
                (W3C.CSS.BreakInside.global(.unset), "unset"),
            ]
        )
        func `break-inside values are written as CSS names them`(value: W3C.CSS.BreakInside, expected: String) {
            #expect(value.description == expected)
        }
    }
}

extension W3C.CSS.ColumnCount {
    @Suite struct Text {
        @Test func `column-count is auto or a positive integer`() {
            let literal: W3C.CSS.ColumnCount = 3
            let zero: W3C.CSS.ColumnCount = 0
            let none: Cardinal = 0
            let two: Cardinal = 2
            #expect(literal.description == "3")
            #expect(zero.description == "1")
            #expect(W3C.CSS.ColumnCount.columns(two).description == "2")
            #expect(W3C.CSS.ColumnCount.columns(none).description == "1")
            #expect(W3C.CSS.ColumnCount.auto.description == "auto")
            #expect(W3C.CSS.ColumnCount.global(.revert).description == "revert")
        }
    }
}

extension W3C.CSS.ColumnFill {
    @Suite struct Text {
        @Test func `column-fill values are written as CSS names them`() {
            #expect(W3C.CSS.ColumnFill.auto.description == "auto")
            #expect(W3C.CSS.ColumnFill.balance.description == "balance")
            #expect(W3C.CSS.ColumnFill.balanceAll.description == "balance-all")
            #expect(W3C.CSS.ColumnFill.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.ColumnGap {
    @Suite struct Text {
        @Test func `a number literal is a length in px`() {
            let whole: W3C.CSS.ColumnGap = 16
            let fraction: W3C.CSS.ColumnGap = 1.5
            #expect(whole.description == "16px")
            #expect(fraction.description == "1.5px")
            #expect(W3C.CSS.ColumnGap.normal.description == "normal")
            #expect(W3C.CSS.ColumnGap.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.ColumnRule {
    @Suite struct Text {
        @Test func `the parts of column-rule are separated by one space`() {
            let style = W3C.CSS.LineStyle.dashed
            let width = W3C.CSS.BorderWidth.Width.thick
            let color = W3C.CSS.Color.named(.red)
            let noColor: W3C.CSS.Color? = nil
            #expect(W3C.CSS.ColumnRule.rule(style, width, color).description == "dashed thick red")
            #expect(W3C.CSS.ColumnRule.rule(style, width, noColor).description == "dashed thick")
            #expect(W3C.CSS.ColumnRule.rule(style, width).description == "dashed thick")
            #expect(W3C.CSS.ColumnRule.rule(style, color).description == "dashed red")
            #expect(W3C.CSS.ColumnRule.rule(style).description == "dashed")
            #expect(W3C.CSS.ColumnRule.global(.initial).description == "initial")
        }
    }
}

extension W3C.CSS.ColumnRuleColor {
    @Suite struct Text {
        @Test func `column-rule-color is a color`() {
            let value = W3C.CSS.ColumnRuleColor.rule(W3C.CSS.Color.named(.blue))
            #expect(value.description == "blue")
            #expect(value.declaration.description == "column-rule-color:blue")
            #expect(W3C.CSS.ColumnRuleColor.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.ColumnRuleStyle {
    @Suite struct Text {
        @Test func `column-rule-style is a line style`() {
            #expect(W3C.CSS.ColumnRuleStyle.rule(W3C.CSS.LineStyle.dotted).description == "dotted")
            #expect(W3C.CSS.ColumnRuleStyle.global(.revert).description == "revert")
        }
    }
}

extension W3C.CSS.ColumnRuleWidth {
    @Suite struct Text {
        @Test func `column-rule-width is a keyword or a length`() {
            #expect(W3C.CSS.ColumnRuleWidth.thin.description == "thin")
            #expect(W3C.CSS.ColumnRuleWidth.medium.description == "medium")
            #expect(W3C.CSS.ColumnRuleWidth.thick.description == "thick")
            #expect(W3C.CSS.ColumnRuleWidth.length(.px(2)).description == "2px")
            #expect(W3C.CSS.ColumnRuleWidth.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.ColumnSpan {
    @Suite struct Text {
        @Test func `column-span is none or all`() {
            #expect(W3C.CSS.ColumnSpan.none.description == "none")
            #expect(W3C.CSS.ColumnSpan.all.description == "all")
            #expect(W3C.CSS.ColumnSpan.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.ColumnWidth {
    @Suite struct Text {
        @Test func `column-width is auto or a length`() {
            #expect(W3C.CSS.ColumnWidth.auto.description == "auto")
            #expect(W3C.CSS.ColumnWidth.length(.em(12)).description == "12em")
            #expect(W3C.CSS.ColumnWidth.global(.initial).description == "initial")
        }
    }
}

extension W3C.CSS.Columns {
    @Suite struct Text {
        @Test func `columns is a width, a count or both`() {
            #expect(W3C.CSS.Columns.length(.px(200)).description == "200px")
            #expect(W3C.CSS.Columns.width(.auto).description == "auto")
            #expect(W3C.CSS.Columns.count(3).description == "3")
            #expect(W3C.CSS.Columns.both(.length(.em(12)), 3).description == "12em 3")
            #expect(W3C.CSS.Columns.auto.description == "auto")
            #expect(W3C.CSS.Columns.global(.unset).description == "unset")
        }
    }
}
