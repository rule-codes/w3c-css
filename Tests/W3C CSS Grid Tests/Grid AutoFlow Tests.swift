import Testing
import W3C_CSS_Grid
import W3C_CSS_Shared

extension W3C.CSS.GridAutoFlow {
    @Suite struct Serialization {
        @Test func `auto-flow stands on the side of its direction`() {
            #expect(W3C.CSS.Grid.autoFlow(.row, .dense, .fr(1)).description == "auto-flow dense / 1fr")
            #expect(W3C.CSS.Grid.autoFlow(.column, nil, .fr(1)).description == "1fr / auto-flow")
            #expect(W3C.CSS.Grid.explicit([.fr(1)], .autoFlow(.row)).description == "auto-flow / 1fr")
            #expect(W3C.CSS.Grid.explicit([.fr(1)], .autoFlow(.column, .dense)).description == "1fr / auto-flow dense")
        }
    }
}
