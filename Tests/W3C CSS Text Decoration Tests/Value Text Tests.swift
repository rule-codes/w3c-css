import Testing
import W3C_CSS
import W3C_CSS_Text_Decoration
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `TextDecoration is written as CSS spells it`() {
        let values: [W3C.CSS.TextDecoration] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextDecorationLine is written as CSS spells it`() {
        let values: [W3C.CSS.TextDecorationLine] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextDecorationSkip is written as CSS spells it`() {
        let values: [W3C.CSS.TextDecorationSkip] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
