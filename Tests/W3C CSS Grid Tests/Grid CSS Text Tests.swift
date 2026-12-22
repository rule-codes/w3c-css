import Cardinal
import Testing
import W3C_CSS
import W3C_CSS_Grid
import W3C_CSS_Values

@Suite struct `Grid CSS Text Tests` {
    @Test func `an area row is a string with its size and line names`() {
        let plain = W3C.CSS.GridTemplate.AreaRow("head")
        let sized = W3C.CSS.GridTemplate.AreaRow("head", size: .px(40))
        let named = W3C.CSS.GridTemplate.AreaRow("side main", lineNamesBefore: ["body", "top"], lineNamesAfter: ["end"], size: .fr(1))

        #expect(plain.description == #""head""#)
        #expect(sized.description == #""head" 40px"#)
        #expect(named.description == #"[body top] "side main" 1fr [end]"#)
    }

    @Test func `grid-template writes its rows, then a slash and its columns`() {
        let rows: [W3C.CSS.GridTemplate.AreaRow] = [
            .init("head", size: .px(40)),
            .init("side main", size: .fr(1)),
        ]

        #expect(W3C.CSS.GridTemplate.namedAreas(rows, columns: [.px(200), .fr(1)]).description == #""head" 40px "side main" 1fr / 200px 1fr"#)
        #expect(W3C.CSS.GridTemplate.namedAreas(rows).description == #""head" 40px "side main" 1fr"#)
        #expect(W3C.CSS.GridTemplate.rowsColumns([.px(50), .auto], [.fr(1)]).description == "50px auto / 1fr")
        #expect(W3C.CSS.GridTemplate.none.description == "none")
        #expect(W3C.CSS.GridTemplate.global(.inherit).description == "inherit")
    }

    @Test func `a named track puts its line names around its size`() {
        let column = W3C.CSS.GridTemplateColumns.NamedTrack(before: "a", size: .fr(1), after: "b")
        let row = W3C.CSS.GridTemplateRows.NamedTrack(before: "a", size: .fr(1), after: "b")

        #expect(column.description == "[a] 1fr [b]")
        #expect(row.description == "[a] 1fr [b]")
        #expect(W3C.CSS.GridTemplateColumns.NamedTrack(size: .auto).description == "auto")
        #expect(W3C.CSS.GridTemplateRows.NamedTrack(size: .auto).description == "auto")
    }

    @Test func `the names of one grid line share one pair of brackets`() {
        let columns: [W3C.CSS.GridTemplateColumns.NamedTrack] = [
            .init(before: "a", size: .fr(1), after: "b"),
            .init(before: "c", size: .fr(2)),
            .init(size: .fr(3), after: "d"),
            .init(size: .auto),
        ]
        let rows: [W3C.CSS.GridTemplateRows.NamedTrack] = [
            .init(before: "a", size: .fr(1), after: "b"),
            .init(before: "c", size: .fr(2), after: "d"),
        ]

        #expect(W3C.CSS.GridTemplateColumns.named(columns).description == "[a] 1fr [b c] 2fr 3fr [d] auto")
        #expect(W3C.CSS.GridTemplateRows.named(rows).description == "[a] 1fr [b c] 2fr [d]")
    }

    @Test func `grid-template-rows lists or repeats its tracks`() {
        let rows: [W3C.CSS.GridTemplateRows] = [
            .none,
            .tracks([.px(40), .fr(1)]),
            .repeat(3, [.fr(1)]),
            .autoFill([.px(40)]),
            .autoFit([.px(40)]),
            .subgrid,
            .global(.unset),
        ]

        #expect(
            rows.map(\.description) == [
                "none", "40px 1fr", "repeat(3, 1fr)", "repeat(auto-fill, 40px)", "repeat(auto-fit, 40px)", "subgrid", "unset",
            ]
        )
    }

    @Test func `grid with auto-flow and no track size writes auto on the other side`() {
        #expect(W3C.CSS.Grid.autoFlow(.row, nil, nil).description == "auto-flow / auto")
        #expect(W3C.CSS.Grid.autoFlow(.column, .dense, nil).description == "auto / auto-flow dense")
    }

    @Test func `grid-area is a name, a span or line numbers`() {
        let two: Cardinal = 2

        #expect(W3C.CSS.GridArea.span(two).description == "span 2")
        #expect(W3C.CSS.GridArea.span("main").description == "span main")
        #expect(W3C.CSS.GridArea.name("main").description == "main")
        #expect(W3C.CSS.GridArea.auto.description == "auto")
        #expect(W3C.CSS.GridArea.area(.init(1, 2)).description == "1 / 2")
        #expect(W3C.CSS.GridArea.global(.initial).description == "initial")
    }

    @Test func `area coordinates write every line given`() {
        let one = W3C.CSS.GridLine(1)
        let two = W3C.CSS.GridLine(2)
        let three = W3C.CSS.GridLine(3)
        let four = W3C.CSS.GridLine(4)

        #expect(W3C.CSS.GridAreaCoordinates(1, 2).description == "1 / 2")
        #expect(W3C.CSS.GridAreaCoordinates(1, 2, 3, 4).description == "1 / 2 / 3 / 4")
        #expect(W3C.CSS.GridAreaCoordinates(rowStart: one, columnStart: two).description == "1 / 2")
        #expect(W3C.CSS.GridAreaCoordinates(rowStart: one, columnStart: two, rowEnd: three).description == "1 / 2 / 3")
        #expect(W3C.CSS.GridAreaCoordinates(rowStart: one, columnStart: two, columnEnd: four).description == "1 / 2 / auto / 4")
    }

    @Test func `a grid line is a number, a name, a span or auto`() {
        let two: Cardinal = 2

        #expect(W3C.CSS.GridLine(3).description == "3")
        #expect(W3C.CSS.GridLine("sidebar").description == "sidebar")
        #expect(W3C.CSS.GridLine(span: two).description == "span 2")
        #expect(W3C.CSS.GridLine(span: "sidebar").description == "span sidebar")
        #expect(W3C.CSS.GridLine.auto.description == "auto")
        #expect(W3C.CSS.GridLine.end(1).description == "-1")
        #expect(W3C.CSS.GridLine.end(-2).description == "-2")
    }

    @Test func `grid-auto-flow is a direction, densely or not`() {
        let flows: [W3C.CSS.GridAutoFlow] = [.row, .column, .rowDense, .columnDense, .global(.revert)]

        #expect(flows.map(\.description) == ["row", "column", "row dense", "column dense", "revert"])
    }

    @Test func `grid-column places an item`() {
        let columns: [W3C.CSS.GridColumn] = [
            .auto, .line(2), .name("main"), .span(3), .spanTo("end"), .placement(.line(1), .lineEnd(1)), .global(.inherit),
        ]

        #expect(columns.map(\.description) == ["auto", "2", "main", "span 3", "span end", "1 / -1", "inherit"])
    }

    @Test func `grid-row places an item`() {
        let rows: [W3C.CSS.GridRow] = [
            .auto, .line(2), .name("main"), .span(3), .spanTo("end"), .placement(.line(1), .lineEnd(1)), .global(.inherit),
        ]

        #expect(rows.map(\.description) == ["auto", "2", "main", "span 3", "span end", "1 / -1", "inherit"])
    }

    @Test func `a grid-column and a grid-row value count an end line from the end`() {
        let columns: [W3C.CSS.GridColumnValue] = [.auto, .line(2), .lineEnd(2), .lineEnd(-3), .name("main"), .span(3), .spanTo("end")]
        let rows: [W3C.CSS.GridRowValue] = [.auto, .line(2), .lineEnd(2), .lineEnd(-3), .name("main"), .span(3), .spanTo("end")]
        let text = ["auto", "2", "-2", "-3", "main", "span 3", "span end"]

        #expect(columns.map(\.description) == text)
        #expect(rows.map(\.description) == text)
    }

    @Test func `the start and end longhands take a line`() {
        let columnStart: [W3C.CSS.GridColumnStart] = [.auto, .line(2), .lineEnd(1), .name("main"), .span(3), .spanTo("end"), .global(.unset)]
        let columnEnd: [W3C.CSS.GridColumnEnd] = [.auto, .line(2), .lineEnd(1), .name("main"), .span(3), .spanTo("end"), .global(.unset)]
        let rowStart: [W3C.CSS.GridRowStart] = [.auto, .line(2), .lineEnd(1), .name("main"), .span(3), .spanTo("end"), .global(.unset)]
        let rowEnd: [W3C.CSS.GridRowEnd] = [.auto, .line(2), .lineEnd(1), .name("main"), .span(3), .spanTo("end"), .global(.unset)]
        let text = ["auto", "2", "-1", "main", "span 3", "span end", "unset"]

        #expect(columnStart.map(\.description) == text)
        #expect(columnEnd.map(\.description) == text)
        #expect(rowStart.map(\.description) == text)
        #expect(rowEnd.map(\.description) == text)
    }
}
