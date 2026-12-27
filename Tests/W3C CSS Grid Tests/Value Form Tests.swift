import Testing
import W3C_CSS
import W3C_CSS_Grid
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `a grid writes its rows and columns`() {
        #expect(W3C.CSS.Grid.template([.fr(1), .auto], [.lengthPercentage(.px(4))]).description == "1fr auto / 4px")
        #expect(W3C.CSS.Grid.explicit([.fitContent(.px(4))], .autoFlow(.row, .dense, .fr(2))).description == "auto-flow dense 2fr / fit-content(4px)")
    }

    @Test func `an automatic track has a size, a limit or a list`() {
        #expect(W3C.CSS.GridAutoColumns.multiple([.fr(1.5), .auto]).description == "1.5fr auto")
        #expect(W3C.CSS.GridAutoColumns.fitContent(.px(4)).description == "fit-content(4px)")
        #expect(W3C.CSS.GridAutoColumns.minMax(.minContent, .fr(1.5)).description == "minmax(min-content, 1.5fr)")
        #expect(W3C.CSS.GridAutoRows.multiple([.fr(1.5), .auto]).description == "1.5fr auto")
        #expect(W3C.CSS.GridAutoRows.fitContent(.px(4)).description == "fit-content(4px)")
        #expect(W3C.CSS.GridAutoRows.minMax(.minContent, .maxContent).description == "minmax(min-content, max-content)")
    }

    @Test func `a line counted from the end is negative`() {
        #expect(W3C.CSS.GridColumnEnd.lineEnd(2).description == "-2")
        #expect(W3C.CSS.GridColumnEnd.lineEnd(-2).description == "-2")
        #expect(W3C.CSS.GridColumnStart.lineEnd(2).description == "-2")
        #expect(W3C.CSS.GridColumnStart.lineEnd(-2).description == "-2")
        #expect(W3C.CSS.GridRowEnd.lineEnd(2).description == "-2")
        #expect(W3C.CSS.GridRowEnd.lineEnd(-2).description == "-2")
        #expect(W3C.CSS.GridRowStart.lineEnd(2).description == "-2")
        #expect(W3C.CSS.GridRowStart.lineEnd(-2).description == "-2")
    }

    @Test func `a template repeats its tracks`() {
        #expect(W3C.CSS.GridTemplateColumns.repeat(2, [.fr(1), .auto]).description == "repeat(2, 1fr auto)")
        #expect(W3C.CSS.GridTemplateColumns.autoFit([.fr(1), .auto]).description == "repeat(auto-fit, 1fr auto)")
    }
}
