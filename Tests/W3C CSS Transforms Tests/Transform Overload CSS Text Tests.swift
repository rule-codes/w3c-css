import Testing
import W3C_CSS
import W3C_CSS_Transforms
import W3C_CSS_Values

@Suite struct `Transform Overload CSS Text Tests` {
    @Test func `scale takes numbers or percentages`() {
        let two: W3C.CSS.NumberPercentage = .number(W3C.CSS.Number(2))
        let half: W3C.CSS.NumberPercentage = .percentage(W3C.CSS.Percentage(50))
        let number = W3C.CSS.Number(2.5)
        #expect(W3C.CSS.TransformFunction.scale(two, half).description == "scale(2, 50%)")
        #expect(W3C.CSS.TransformFunction.scale(number).description == "scale(2.5)")
    }

    @Test func `scale factors may be integers or fractions`() {
        let one: Int = 1
        let two: Int = 2
        let three: Int = 3
        let fraction: Double = 1.5
        #expect(W3C.CSS.TransformFunction.scale3d(sx: one, sy: two, sz: three).description == "scale3d(1, 2, 3)")
        #expect(W3C.CSS.TransformFunction.scaleX(fraction).description == "scaleX(1.5)")
        #expect(W3C.CSS.TransformFunction.scaleY(two).description == "scaleY(2)")
        #expect(W3C.CSS.TransformFunction.scaleZ(fraction).description == "scaleZ(1.5)")
    }

    @Test func `translate with one distance leaves the vertical distance out`() {
        let distance: W3C.CSS.LengthPercentage = .length(.px(10))
        #expect(W3C.CSS.TransformFunction.translate(distance).description == "translate(10px)")
    }
}
