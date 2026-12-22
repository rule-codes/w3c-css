import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Values

extension `BorderWidth Tests` {
    @Test(.timeLimit(.minutes(1)))
    func `a length becomes the width of a border image's every side`() {
        #expect(W3C.CSS.BorderImage.Width.length(.px(3)).top == .lengthPercentage(.length(.px(3))))
        #expect(W3C.CSS.BorderImage.Outset.length(.px(3)).top == .length(.px(3)))
    }
}
