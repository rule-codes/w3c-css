import Testing
import W3C_CSS_Images
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS.Image {
    @Suite struct Variables {
        @Test func `an image is read from a custom property`() {
            #expect(W3C.CSS.Image.variable("seal").description == "var(--seal)")
        }
    }
}
