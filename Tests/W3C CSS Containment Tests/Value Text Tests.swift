import Testing
import W3C_CSS
import W3C_CSS_Containment
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `Contain is written as CSS spells it`() {
        let values: [W3C.CSS.Contain] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Content is written as CSS spells it`() {
        let values: [W3C.CSS.Content] = [.normal, .none, .openQuote, .closeQuote, .noOpenQuote, .noCloseQuote, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "none", "open-quote", "close-quote", "no-open-quote", "no-close-quote", "inherit"])
    }
}
