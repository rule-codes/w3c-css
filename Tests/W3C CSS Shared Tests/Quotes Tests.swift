import Testing
import W3C_CSS_Shared

@Suite struct `Quotes Tests` {
    @Test func `each quote is one escaped string`() {
        #expect(Quotes.doubleQuotes.description == #""\"" "\"""#)
        #expect(Quotes.frenchQuotes.description == #""«" "»""#)
    }
}
