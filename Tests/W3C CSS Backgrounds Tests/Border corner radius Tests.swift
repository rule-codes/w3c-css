import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Border corner radius Tests` {
    @Test func `border-top-left-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderTopLeftRadius] = [
            .init(.length(.px(4))),
            .init(radius: .length(.px(4))),
            .init(.length(.px(4)), .percentage(50)),
            .init(horizontalRadius: .length(.px(2)), verticalRadius: .length(.px(3))),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderTopLeftRadius.property == "border-top-left-radius")
        #expect(radii.map(\.description) == ["4px", "4px", "4px 50%", "2px 3px", "25%"])
    }

    @Test func `border-top-right-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderTopRightRadius] = [
            .init(.length(.px(4))),
            .init(radius: .length(.px(4))),
            .init(.length(.px(4)), .percentage(50)),
            .init(horizontalRadius: .length(.px(2)), verticalRadius: .length(.px(3))),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderTopRightRadius.property == "border-top-right-radius")
        #expect(radii.map(\.description) == ["4px", "4px", "4px 50%", "2px 3px", "25%"])
    }

    @Test func `border-bottom-left-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderBottomLeftRadius] = [
            .init(.length(.px(4))),
            .init(radius: .length(.px(4))),
            .init(.length(.px(4)), .percentage(50)),
            .init(horizontalRadius: .length(.px(2)), verticalRadius: .length(.px(3))),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderBottomLeftRadius.property == "border-bottom-left-radius")
        #expect(radii.map(\.description) == ["4px", "4px", "4px 50%", "2px 3px", "25%"])
    }

    @Test func `border-bottom-right-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderBottomRightRadius] = [
            .init(.length(.px(4))),
            .init(radius: .length(.px(4))),
            .init(.length(.px(4)), .percentage(50)),
            .init(horizontalRadius: .length(.px(2)), verticalRadius: .length(.px(3))),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderBottomRightRadius.property == "border-bottom-right-radius")
        #expect(radii.map(\.description) == ["4px", "4px", "4px 50%", "2px 3px", "25%"])
    }

    @Test func `border-start-start-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderStartStartRadius] = [
            .init(.length(.px(4))),
            .init(radius: .length(.px(4))),
            .init(.length(.px(4)), .percentage(50)),
            .init(horizontalRadius: .length(.px(2)), verticalRadius: .length(.px(3))),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderStartStartRadius.property == "border-start-start-radius")
        #expect(radii.map(\.description) == ["4px", "4px", "4px 50%", "2px 3px", "25%"])
    }

    @Test func `border-start-end-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderStartEndRadius] = [
            .init(.length(.px(4))),
            .init(radius: .length(.px(4))),
            .init(.length(.px(4)), .percentage(50)),
            .init(horizontalRadius: .length(.px(2)), verticalRadius: .length(.px(3))),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderStartEndRadius.property == "border-start-end-radius")
        #expect(radii.map(\.description) == ["4px", "4px", "4px 50%", "2px 3px", "25%"])
    }

    @Test func `border-end-start-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderEndStartRadius] = [
            .radius(.length(.px(4))),
            .horizontalVertical(.length(.px(4)), .percentage(50)),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderEndStartRadius.property == "border-end-start-radius")
        #expect(radii.map(\.description) == ["4px", "4px 50%", "25%"])
    }

    @Test func `border-end-end-radius writes a circle as one length and an ellipse as two`() {
        let radii: [W3C.CSS.BorderEndEndRadius] = [
            .radius(.length(.px(4))),
            .horizontalVertical(.length(.px(4)), .percentage(50)),
            .lengthPercentage(.percentage(25)),
        ]
        #expect(W3C.CSS.BorderEndEndRadius.property == "border-end-end-radius")
        #expect(radii.map(\.description) == ["4px", "4px 50%", "25%"])
    }
}
