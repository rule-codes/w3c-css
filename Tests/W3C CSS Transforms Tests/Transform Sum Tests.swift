import Testing
import W3C_CSS_Shared
import W3C_CSS_Transforms
import W3C_CSS_Values

extension W3C.CSS.Transform {
    @Suite struct Sums {
        @Test func `none adds nothing and a keyword stands for the whole value`() {
            #expect((W3C.CSS.Transform.none + .none).description == "none")
            #expect((W3C.CSS.Transform.global(.inherit) + .rotate(.deg(10))).description == "inherit")
            #expect((W3C.CSS.Transform.rotate(.deg(10)) + .global(.inherit)).description == "inherit")
            #expect((W3C.CSS.Transform.rotate(.deg(10)) + .none).description == "rotate(10deg)")
            #expect((W3C.CSS.Transform.rotate(.deg(10)) + .rotate(.deg(20))).description == "rotate(10deg) rotate(20deg)")
        }
    }
}
