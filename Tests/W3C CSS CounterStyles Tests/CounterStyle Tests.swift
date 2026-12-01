import Testing
import W3C_CSS_CounterStyles
import W3C_CSS_Shared
import W3C_CSS_Syntax

@Suite struct `CounterStyle Tests` {
    @Test func `the rule is named counter-style`() {
        #expect(CounterStyle.identifier == "counter-style")
    }
}

@Suite struct `CounterStyle Rule Tests` {
    @Test func `descriptors keep their order and strings are escaped`() {
        let style = CounterStyle("thumbs").system(.cyclic).symbols(["👍", "\""]).suffix(" ")
        #expect(style.description == #"@counter-style thumbs { system: cyclic; symbols: "👍" "\""; suffix: " "; }"#)
    }
}
