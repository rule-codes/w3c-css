import Testing
import W3C_CSS_Shared

@Suite struct `Quotes Tests` {
    @Test func `each quote is one escaped string`() {
        #expect(W3C.CSS.Quotes.doubleQuotes.description == #""\"" "\"""#)
        #expect(W3C.CSS.Quotes.frenchQuotes.description == #""«" "»""#)
    }
}
