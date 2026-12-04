import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Media_Queries

extension W3C.CSS.Media {
    @Suite
    struct Preferences {
        @Test
        func `reduced transparency`() {
            #expect(W3C.CSS.Media.prefersReducedTransparency().rawValue == "@media (prefers-reduced-transparency: reduce)")
        }

        @Test
        func `forced colors`() {
            #expect(W3C.CSS.Media.forcedColors().rawValue == "@media (forced-colors: active)")
        }
    }
}
