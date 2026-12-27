import Testing
import W3C_CSS

@Suite struct `Value Text Tests` {
    @Test func `Quotes is written as CSS spells it`() {
        let values: [W3C.CSS.Quotes] = [.none, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "auto", "inherit"])
    }
}
