import Testing
import W3C
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Syntax
import W3C_CSS_UI
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `speech without a change is normal`() {
        #expect(W3C.CSS.SpeakAs().description == "normal")
    }

    @Test func `one operation is no list`() {
        #expect(W3C.CSS.WebkitMaskComposite([.copy]) == .operation(.copy))
    }
}
