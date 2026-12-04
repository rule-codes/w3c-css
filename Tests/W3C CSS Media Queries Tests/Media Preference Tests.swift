import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Media_Queries

@Suite
struct `Media Preference Tests` {
    @Test
    func `reduced transparency`() {
        #expect(W3C.CSS.Media.prefersReducedTransparency().rawValue == "@media (prefers-reduced-transparency: reduce)")
    }

    @Test
    func `forced colors`() {
        #expect(W3C.CSS.Media.forcedColors().rawValue == "@media (forced-colors: active)")
    }
}
