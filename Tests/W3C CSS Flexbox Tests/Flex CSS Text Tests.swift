import Testing
import W3C_CSS
import W3C_CSS_Flexbox
import W3C_CSS_Values

extension W3C.CSS.FlexBasis {
    @Suite struct Text {
        @Test func `a number literal is a length in px`() {
            let whole: W3C.CSS.FlexBasis = 100
            let fraction: W3C.CSS.FlexBasis = 12.5
            #expect(whole.description == "100px")
            #expect(fraction.description == "12.5px")
        }

        @Test func `keywords and lengths are written as CSS names them`() {
            #expect(W3C.CSS.FlexBasis.auto.description == "auto")
            #expect(W3C.CSS.FlexBasis.content.description == "content")
            #expect(W3C.CSS.FlexBasis.minContent.description == "min-content")
            #expect(W3C.CSS.FlexBasis.maxContent.description == "max-content")
            #expect(W3C.CSS.FlexBasis.fitContent.description == "fit-content")
            #expect(W3C.CSS.FlexBasis.lengthPercentage(.percentage(50)).description == "50%")
            #expect(W3C.CSS.FlexBasis.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.FlexGrow {
    @Suite struct Text {
        @Test func `a number literal is a unitless number`() {
            let whole: W3C.CSS.FlexGrow = 2
            let fraction: W3C.CSS.FlexGrow = 1.5
            #expect(whole.description == "2")
            #expect(fraction.description == "1.5")
            #expect(W3C.CSS.FlexGrow.global(.initial).description == "initial")
        }
    }
}

extension W3C.CSS.FlexShrink {
    @Suite struct Text {
        @Test func `a number literal is a unitless number`() {
            let whole: W3C.CSS.FlexShrink = 0
            let fraction: W3C.CSS.FlexShrink = 0.5
            #expect(whole.description == "0")
            #expect(fraction.description == "0.5")
            #expect(W3C.CSS.FlexShrink.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.Flex.Property {
    @Suite struct Text {
        @Test func `the three parts are grow, shrink and basis`() {
            let value = W3C.CSS.Flex.Property.custom(grow: 1, shrink: 0, basis: .auto)
            #expect(value.description == "1 0 auto")
            #expect(value.declaration.description == "flex:1 0 auto")
        }

        @Test func `keywords are written as CSS names them`() {
            #expect(W3C.CSS.Flex.Property.initial.description == "initial")
            #expect(W3C.CSS.Flex.Property.auto.description == "auto")
            #expect(W3C.CSS.Flex.Property.none.description == "none")
            #expect(W3C.CSS.Flex.Property.global(.revert).description == "revert")
        }
    }
}

extension W3C.CSS.FlexDirection {
    @Suite struct Text {
        @Test func `directions are written as CSS names them`() {
            #expect(W3C.CSS.FlexDirection.row.description == "row")
            #expect(W3C.CSS.FlexDirection.rowReverse.description == "row-reverse")
            #expect(W3C.CSS.FlexDirection.column.description == "column")
            #expect(W3C.CSS.FlexDirection.columnReverse.description == "column-reverse")
            #expect(W3C.CSS.FlexDirection.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.FlexWrap {
    @Suite struct Text {
        @Test func `wrapping is written as CSS names it`() {
            #expect(W3C.CSS.FlexWrap.nowrap.description == "nowrap")
            #expect(W3C.CSS.FlexWrap.wrap.description == "wrap")
            #expect(W3C.CSS.FlexWrap.wrapReverse.description == "wrap-reverse")
            #expect(W3C.CSS.FlexWrap.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.FlexFlow {
    @Suite struct Text {
        @Test func `flex-flow is the direction then the wrap`() {
            #expect(W3C.CSS.FlexFlow.flexFlow(.column, .wrapReverse).description == "column wrap-reverse")
            #expect(W3C.CSS.FlexFlow.global(.initial).description == "initial")
        }
    }
}

extension W3C.CSS.Gap {
    @Suite struct Text {
        @Test func `one value sets both gaps`() {
            #expect(W3C.CSS.Gap.length(.em(1.5)).description == "1.5em")
            #expect(W3C.CSS.Gap.percentage(W3C.CSS.Percentage(5)).description == "5%")
        }

        @Test func `two values are the row gap then the column gap`() {
            let value = W3C.CSS.Gap.percentage(W3C.CSS.Percentage(5), W3C.CSS.Percentage(10))
            #expect(value.description == "5% 10%")
            #expect(W3C.CSS.Gap.double(.normal, .length(.px(8))).description == "normal 8px")
            #expect(W3C.CSS.Gap.global(.inherit).description == "inherit")
        }

        @Test func `a gap value is normal, a length or a percentage`() {
            #expect(W3C.CSS.GapValue.normal.description == "normal")
            #expect(W3C.CSS.GapValue.length(.px(4)).description == "4px")
            #expect(W3C.CSS.GapValue.percentage(W3C.CSS.Percentage(25)).description == "25%")
        }
    }
}

extension W3C.CSS.RowGap {
    @Suite struct Text {
        @Test func `row-gap is normal or a length-percentage`() {
            #expect(W3C.CSS.RowGap.normal.description == "normal")
            #expect(W3C.CSS.RowGap.lengthPercentage(.px(8)).description == "8px")
            #expect(W3C.CSS.RowGap.global(.revert).description == "revert")
        }
    }
}

extension W3C.CSS.Order {
    @Suite struct Text {
        @Test func `order is an integer, negative ones included`() {
            let value: W3C.CSS.Order = -1
            #expect(value.description == "-1")
            #expect(W3C.CSS.Order.defaultValue.description == "0")
            #expect(W3C.CSS.Order.global(.unset).description == "unset")
        }
    }
}
