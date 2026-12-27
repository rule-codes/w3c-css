import Testing
import W3C
import W3C_CSS
import W3C_CSS_Transforms
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `transforms join in order`() {
        let one = W3C.CSS.Transform.rotate(.deg(1))
        let two = W3C.CSS.Transform.scaleX(2)
        let three = W3C.CSS.Transform.translateX(.px(3))
        #expect((one + two + three).description == "rotate(1deg) scaleX(2) translateX(3px)")
        #expect((one + (two + three)).description == "rotate(1deg) scaleX(2) translateX(3px)")
        #expect(((one + two) + (three + one)).description == "rotate(1deg) scaleX(2) translateX(3px) rotate(1deg)")
    }
}
