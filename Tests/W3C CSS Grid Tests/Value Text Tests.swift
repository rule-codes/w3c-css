import Testing
import W3C_CSS
import W3C_CSS_Grid
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `Grid is written as CSS spells it`() {
        let values: [W3C.CSS.Grid] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `GridAutoColumns is written as CSS spells it`() {
        let values: [W3C.CSS.GridAutoColumns] = [.auto, .minContent, .maxContent, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "min-content", "max-content", "inherit"])
    }

    @Test func `GridAutoRows is written as CSS spells it`() {
        let values: [W3C.CSS.GridAutoRows] = [.auto, .minContent, .maxContent, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "min-content", "max-content", "inherit"])
    }

    @Test func `GridTemplateAreas is written as CSS spells it`() {
        let values: [W3C.CSS.GridTemplateAreas] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `GridTemplateColumns is written as CSS spells it`() {
        let values: [W3C.CSS.GridTemplateColumns] = [.none, .subgrid, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "subgrid", "inherit"])
    }

    @Test func `GridTrackSize is written as CSS spells it`() {
        let values: [W3C.CSS.GridTrackSize] = [.minContent, .maxContent]
        #expect(values.map(\.description) == ["min-content", "max-content"])
    }

    @Test func `MinMaxValue is written as CSS spells it`() {
        let values: [W3C.CSS.MinMaxValue] = [.auto, .minContent, .maxContent]
        #expect(values.map(\.description) == ["auto", "min-content", "max-content"])
    }
}
