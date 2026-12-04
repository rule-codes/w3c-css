import Testing
import W3C_CSS_Images
import W3C_CSS_Masking
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS.Mask {
    @Suite struct Images {
        @Test func `a mask takes an image held in a custom property`() {
            let mask = W3C.CSS.Mask.configuration(.init(.image(.variable("seal")), position: .center, size: .contain, repeat: .noRepeat))
            #expect(mask.description == "var(--seal) center / contain no-repeat")
        }
    }
}
