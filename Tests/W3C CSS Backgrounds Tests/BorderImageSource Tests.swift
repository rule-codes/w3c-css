import Testing
import W3C_CSS_Backgrounds
import W3C_CSS_Shared

@Suite struct `BorderImageSource Tests` {
    @Test func `a url is wrapped once`() {
        #expect(W3C.CSS.BorderImageSource.url("a.png").description == #"url("a.png")"#)
    }
}
