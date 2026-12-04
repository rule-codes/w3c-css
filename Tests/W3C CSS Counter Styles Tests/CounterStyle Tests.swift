import Testing
import W3C_CSS_Counter_Styles
import W3C_CSS_Shared
import W3C_CSS_Syntax

@Suite struct `CounterStyle Tests` {
    @Test func `the rule is named counter-style`() {
        #expect(W3C.CSS.CounterStyle.identifier == "counter-style")
    }
}

extension W3C.CSS.CounterStyle {
    @Suite struct Rules {
        @Test func `descriptors keep their order and strings are escaped`() {
            let style = W3C.CSS.CounterStyle("thumbs").system(.cyclic).symbols(["👍", "\""]).suffix(" ")
            #expect(style.description == #"@counter-style thumbs { system: cyclic; symbols: "👍" "\""; suffix: " "; }"#)
        }
    }
}
