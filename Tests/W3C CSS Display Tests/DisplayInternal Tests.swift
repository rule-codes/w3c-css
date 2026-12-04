import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

enum `DisplayInternal Tests` {}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Table Values Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayInternal.tableRowGroup, "table-row-group"),
            (W3C.CSS.DisplayInternal.tableHeaderGroup, "table-header-group"),
            (W3C.CSS.DisplayInternal.tableFooterGroup, "table-footer-group"),
            (W3C.CSS.DisplayInternal.tableRow, "table-row"),
            (W3C.CSS.DisplayInternal.tableCell, "table-cell"),
            (W3C.CSS.DisplayInternal.tableColumnGroup, "table-column-group"),
            (W3C.CSS.DisplayInternal.tableColumn, "table-column"),
            (W3C.CSS.DisplayInternal.tableCaption, "table-caption"),
        ])
        func `table-related values initialize correctly`(
            value: W3C.CSS.DisplayInternal,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Ruby Values Initialization` {
        @Test(arguments: [
            (W3C.CSS.DisplayInternal.rubyBase, "ruby-base"),
            (W3C.CSS.DisplayInternal.rubyText, "ruby-text"),
            (W3C.CSS.DisplayInternal.rubyBaseContainer, "ruby-base-container"),
            (W3C.CSS.DisplayInternal.rubyTextContainer, "ruby-text-container"),
        ])
        func `ruby-related values initialize correctly`(
            value: W3C.CSS.DisplayInternal,
            expected: String
        ) {
            #expect(value.rawValue == expected)
            #expect(value.description == expected)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Table Raw Value Initialization` {
        @Test(arguments: [
            ("table-row-group", W3C.CSS.DisplayInternal.tableRowGroup),
            ("table-header-group", W3C.CSS.DisplayInternal.tableHeaderGroup),
            ("table-footer-group", W3C.CSS.DisplayInternal.tableFooterGroup),
            ("table-row", W3C.CSS.DisplayInternal.tableRow),
            ("table-cell", W3C.CSS.DisplayInternal.tableCell),
            ("table-column-group", W3C.CSS.DisplayInternal.tableColumnGroup),
            ("table-column", W3C.CSS.DisplayInternal.tableColumn),
            ("table-caption", W3C.CSS.DisplayInternal.tableCaption),
        ])
        func `creates displayInternal from valid table raw values`(
            rawValue: String,
            expected: W3C.CSS.DisplayInternal
        ) {
            #expect(W3C.CSS.DisplayInternal(rawValue: rawValue) == expected)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Ruby Raw Value Initialization` {
        @Test(arguments: [
            ("ruby-base", W3C.CSS.DisplayInternal.rubyBase),
            ("ruby-text", W3C.CSS.DisplayInternal.rubyText),
            ("ruby-base-container", W3C.CSS.DisplayInternal.rubyBaseContainer),
            ("ruby-text-container", W3C.CSS.DisplayInternal.rubyTextContainer),
        ])
        func `creates displayInternal from valid ruby raw values`(
            rawValue: String,
            expected: W3C.CSS.DisplayInternal
        ) {
            #expect(W3C.CSS.DisplayInternal(rawValue: rawValue) == expected)
        }

        @Test func `returns nil for invalid raw values`() {
            #expect(W3C.CSS.DisplayInternal(rawValue: "invalid") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "block") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "table") == nil)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Hashable Conformance` {
        @Test func `equal table values are equal`() {
            let display1 = W3C.CSS.DisplayInternal.tableCell
            let display2 = W3C.CSS.DisplayInternal.tableCell
            #expect(display1 == display2)
        }

        @Test func `different table values are not equal`() {
            let display1 = W3C.CSS.DisplayInternal.tableCell
            let display2 = W3C.CSS.DisplayInternal.tableRow
            #expect(display1 != display2)
        }

        @Test func `table and ruby values are not equal`() {
            let tableValue = W3C.CSS.DisplayInternal.tableCell
            let rubyValue = W3C.CSS.DisplayInternal.rubyText
            #expect(tableValue != rubyValue)
        }

        @Test func `hashable allows use in sets`() {
            let set: Set<W3C.CSS.DisplayInternal> = [
                .tableRow, .tableCell, .rubyText, .tableRow,
            ]
            #expect(set.count == 3)
            #expect(set.contains(.tableRow))
            #expect(set.contains(.tableCell))
            #expect(set.contains(.rubyText))
        }

        @Test func `hashable allows use as dictionary keys`() {
            let dict: [W3C.CSS.DisplayInternal: String] = [
                .tableRow: "tr",
                .tableCell: "td",
                .rubyText: "rt",
            ]
            #expect(dict[.tableRow] == "tr")
            #expect(dict[.tableCell] == "td")
            #expect(dict[.rubyText] == "rt")
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Table CSS Usage` {
        @Test(arguments: [
            (W3C.CSS.DisplayInternal.tableRowGroup, "display: table-row-group"),
            (W3C.CSS.DisplayInternal.tableHeaderGroup, "display: table-header-group"),
            (W3C.CSS.DisplayInternal.tableFooterGroup, "display: table-footer-group"),
            (W3C.CSS.DisplayInternal.tableRow, "display: table-row"),
            (W3C.CSS.DisplayInternal.tableCell, "display: table-cell"),
            (W3C.CSS.DisplayInternal.tableColumnGroup, "display: table-column-group"),
            (W3C.CSS.DisplayInternal.tableColumn, "display: table-column"),
            (W3C.CSS.DisplayInternal.tableCaption, "display: table-caption"),
        ])
        func `table values render correctly in display property`(
            value: W3C.CSS.DisplayInternal,
            expected: String
        ) {
            let display = "display: \(value)"
            #expect(display == expected)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Ruby CSS Usage` {
        @Test(arguments: [
            (W3C.CSS.DisplayInternal.rubyBase, "display: ruby-base"),
            (W3C.CSS.DisplayInternal.rubyText, "display: ruby-text"),
            (W3C.CSS.DisplayInternal.rubyBaseContainer, "display: ruby-base-container"),
            (W3C.CSS.DisplayInternal.rubyTextContainer, "display: ruby-text-container"),
        ])
        func `ruby values render correctly in display property`(
            value: W3C.CSS.DisplayInternal,
            expected: String
        ) {
            let display = "display: \(value)"
            #expect(display == expected)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Table Specification` {
        @Test func `tableRowGroup mimics tbody element`() {
            #expect(W3C.CSS.DisplayInternal.tableRowGroup.rawValue == "table-row-group")
            #expect(W3C.CSS.DisplayInternal.tableRowGroup.description == "table-row-group")
        }

        @Test func `tableHeaderGroup mimics thead element`() {
            #expect(W3C.CSS.DisplayInternal.tableHeaderGroup.rawValue == "table-header-group")
            #expect(W3C.CSS.DisplayInternal.tableHeaderGroup.description == "table-header-group")
        }

        @Test func `tableFooterGroup mimics tfoot element`() {
            #expect(W3C.CSS.DisplayInternal.tableFooterGroup.rawValue == "table-footer-group")
            #expect(W3C.CSS.DisplayInternal.tableFooterGroup.description == "table-footer-group")
        }

        @Test func `tableRow mimics tr element`() {
            #expect(W3C.CSS.DisplayInternal.tableRow.rawValue == "table-row")
            #expect(W3C.CSS.DisplayInternal.tableRow.description == "table-row")
        }

        @Test func `tableCell mimics td element`() {
            #expect(W3C.CSS.DisplayInternal.tableCell.rawValue == "table-cell")
            #expect(W3C.CSS.DisplayInternal.tableCell.description == "table-cell")
        }

        @Test func `tableColumnGroup mimics colgroup element`() {
            #expect(W3C.CSS.DisplayInternal.tableColumnGroup.rawValue == "table-column-group")
            #expect(W3C.CSS.DisplayInternal.tableColumnGroup.description == "table-column-group")
        }

        @Test func `tableColumn mimics col element`() {
            #expect(W3C.CSS.DisplayInternal.tableColumn.rawValue == "table-column")
            #expect(W3C.CSS.DisplayInternal.tableColumn.description == "table-column")
        }

        @Test func `tableCaption mimics caption element`() {
            #expect(W3C.CSS.DisplayInternal.tableCaption.rawValue == "table-caption")
            #expect(W3C.CSS.DisplayInternal.tableCaption.description == "table-caption")
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Ruby Specification` {
        @Test func `rubyBase mimics rb element`() {
            #expect(W3C.CSS.DisplayInternal.rubyBase.rawValue == "ruby-base")
            #expect(W3C.CSS.DisplayInternal.rubyBase.description == "ruby-base")
        }

        @Test func `rubyText mimics rt element`() {
            #expect(W3C.CSS.DisplayInternal.rubyText.rawValue == "ruby-text")
            #expect(W3C.CSS.DisplayInternal.rubyText.description == "ruby-text")
        }

        @Test func `rubyBaseContainer for base grouping`() {
            #expect(W3C.CSS.DisplayInternal.rubyBaseContainer.rawValue == "ruby-base-container")
            #expect(W3C.CSS.DisplayInternal.rubyBaseContainer.description == "ruby-base-container")
        }

        @Test func `rubyTextContainer mimics rtc element`() {
            #expect(W3C.CSS.DisplayInternal.rubyTextContainer.rawValue == "ruby-text-container")
            #expect(W3C.CSS.DisplayInternal.rubyTextContainer.description == "ruby-text-container")
        }

        @Test func `all specification values are present`() {

            let allValues: Set<W3C.CSS.DisplayInternal> = [
                .tableRowGroup, .tableHeaderGroup, .tableFooterGroup,
                .tableRow, .tableCell, .tableColumnGroup, .tableColumn,
                .tableCaption, .rubyBase, .rubyText, .rubyBaseContainer,
                .rubyTextContainer,
            ]
            #expect(allValues.count == 12)
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Edge Cases` {
        @Test func `case insensitive raw value lookup fails`() {
            #expect(W3C.CSS.DisplayInternal(rawValue: "TABLE-ROW") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "Table-Cell") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "RUBY-TEXT") == nil)
        }

        @Test func `whitespace in raw value fails`() {
            #expect(W3C.CSS.DisplayInternal(rawValue: " table-row") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "table-cell ") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: " ruby-text ") == nil)
        }

        @Test func `similar but incorrect values fail`() {
            #expect(W3C.CSS.DisplayInternal(rawValue: "tablerow") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "table_row") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "ruby_text") == nil)
            #expect(W3C.CSS.DisplayInternal(rawValue: "rubytext") == nil)
        }

        @Test func `hyphenated values are parsed correctly`() {
            #expect(W3C.CSS.DisplayInternal(rawValue: "table-row") == W3C.CSS.DisplayInternal.tableRow)
            #expect(W3C.CSS.DisplayInternal(rawValue: "ruby-text") == W3C.CSS.DisplayInternal.rubyText)
            #expect(
                W3C.CSS.DisplayInternal(rawValue: "ruby-base-container") == W3C.CSS.DisplayInternal.rubyBaseContainer
            )
        }
    }
}

extension `DisplayInternal Tests` {
    @Suite
    struct `DisplayInternal - Semantic Categories` {
        @Test func `table structure values`() {
            let structuralValues: [W3C.CSS.DisplayInternal] = [
                .tableRowGroup, .tableHeaderGroup, .tableFooterGroup,
                .tableColumnGroup,
            ]
            #expect(structuralValues.count == 4)
        }

        @Test func `table content values`() {
            let contentValues: [W3C.CSS.DisplayInternal] = [
                .tableRow, .tableCell, .tableColumn, .tableCaption,
            ]
            #expect(contentValues.count == 4)
        }

        @Test func `ruby base values`() {
            let baseValues: [W3C.CSS.DisplayInternal] = [
                .rubyBase, .rubyBaseContainer,
            ]
            #expect(baseValues.count == 2)
            for value in baseValues {
                #expect(value.description.contains("ruby-base"))
            }
        }

        @Test func `ruby annotation values`() {
            let annotationValues: [W3C.CSS.DisplayInternal] = [
                .rubyText, .rubyTextContainer,
            ]
            #expect(annotationValues.count == 2)
            for value in annotationValues {
                #expect(value.description.contains("ruby-text"))
            }
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `DisplayInternal - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `displayInternal raw value lookup 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayInternal(rawValue: "table-row")
                _ = W3C.CSS.DisplayInternal(rawValue: "table-cell")
                _ = W3C.CSS.DisplayInternal(rawValue: "ruby-text")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayInternal equality comparison 100K times`() {
            let tableRow = W3C.CSS.DisplayInternal.tableRow
            let tableCell = W3C.CSS.DisplayInternal.tableCell
            for _ in 0..<100_000 {
                _ = tableRow == tableCell
                _ = tableRow == tableRow
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `displayInternal description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.DisplayInternal.tableRow.description
                _ = W3C.CSS.DisplayInternal.tableCell.description
                _ = W3C.CSS.DisplayInternal.rubyText.description
            }
        }
    }
}
