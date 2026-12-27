import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Lists
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `CounterIncrement is written as CSS spells it`() {
        let values: [W3C.CSS.CounterIncrement] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `CounterReset is written as CSS spells it`() {
        let values: [W3C.CSS.CounterReset] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `CounterSet is written as CSS spells it`() {
        let values: [W3C.CSS.CounterSet] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ListStyle is written as CSS spells it`() {
        let values: [W3C.CSS.ListStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ListStyleImage is written as CSS spells it`() {
        let values: [W3C.CSS.ListStyleImage] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
