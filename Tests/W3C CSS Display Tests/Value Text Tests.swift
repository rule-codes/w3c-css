import Testing
import W3C
import W3C_CSS
import W3C_CSS_Display

@Suite struct `Value Text Tests` {
    @Test func `Display is written as CSS spells it`() {
        let values: [W3C.CSS.Display] = [
            .block, .inline, .inlineBlock, .flex, .inlineFlex, .grid, .inlineGrid, .flowRoot, .none, .contents, .table, .inlineTable, .tableRowGroup, .tableHeaderGroup, .tableFooterGroup, .tableRow,
            .tableCell, .tableColumnGroup, .tableColumn, .tableCaption, .ruby, .rubyBase, .rubyText, .rubyBaseContainer, .rubyTextContainer, .global(.inherit),
        ]
        #expect(
            values.map(\.description) == [
                "block", "inline", "inline-block", "flex", "inline-flex", "grid", "inline-grid", "flow-root", "none", "contents", "table", "inline-table", "table-row-group", "table-header-group",
                "table-footer-group", "table-row", "table-cell", "table-column-group", "table-column", "table-caption", "ruby", "ruby-base", "ruby-text", "ruby-base-container", "ruby-text-container",
                "inherit",
            ]
        )
    }
}
