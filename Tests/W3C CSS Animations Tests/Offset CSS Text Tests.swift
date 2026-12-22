import Testing
import W3C_CSS
import W3C_CSS_Animations
import W3C_CSS_Values

@Suite struct `Offset CSS Text Tests` {
    @Test func `the shorthand with a path or a position`() {
        #expect(W3C.CSS.Offset.path("M 0 0 L 100 100").description == #"path("M 0 0 L 100 100")"#)
        #expect(W3C.CSS.Offset.url("shape.svg").description == #"url("shape.svg")"#)
        #expect(W3C.CSS.Offset.circle(.px(50), at: .center).description == "circle(50px at center)")
        #expect(W3C.CSS.Offset.ray(.deg(45), .closestSide).description == "ray(45deg closest-side)")
        #expect(W3C.CSS.Offset.position(.center).description == "center")
    }

    @Test func `basic shapes as a path`() {
        #expect(W3C.CSS.OffsetPath.path("M 0 0", fillRule: .evenodd).description == #"path(evenodd, "M 0 0")"#)
        #expect(W3C.CSS.OffsetPath.circle(.px(50), at: .center).description == "circle(50px at center)")
        #expect(W3C.CSS.OffsetPath.circle(.px(50)).description == "circle(50px)")
        #expect(W3C.CSS.OffsetPath.ellipse(radiusX: .px(40), radiusY: .px(20), at: .center).description == "ellipse(40px 20px at center)")
        let points: [(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)] = [(10, 10), (90, 10), (50, 90)]
        #expect(W3C.CSS.OffsetPath.polygon(fillRule: .evenodd, points: points).description == "polygon(evenodd, 10px 10px, 90px 10px, 50px 90px)")
        #expect(W3C.CSS.OffsetPath.inset(top: 10, right: 20, bottom: 30, left: 40).description == "inset(10px 20px 30px 40px)")
        #expect(W3C.CSS.OffsetPath.inset(top: 10, right: 20, bottom: 30, left: 40, borderRadius: "5px").description == "inset(10px 20px 30px 40px round 5px)")
    }

    @Test func `a ray, a box and a box with a shape`() {
        let ray = W3C.CSS.OffsetPath.ray(angle: .deg(45), size: .sides, contain: true, position: .center)
        #expect(ray.description == "ray(45deg sides contain at center)")
        #expect(W3C.CSS.OffsetPath.none.description == "none")
        #expect(W3C.CSS.OffsetPath.coordBox(.borderBox).description == "border-box")
        #expect(W3C.CSS.OffsetPath.coordBoxShape(.contentBox, .circle(radius: .closestSide, at: .center)).description == "content-box circle(closest-side at center)")
    }

    @Test func `ray sizes and coordinate boxes`() {
        let sizes: [W3C.CSS.OffsetPath.RaySize] = [.closestSide, .closestCorner, .farthestSide, .farthestCorner, .sides]
        #expect(sizes.map(\.description) == ["closest-side", "closest-corner", "farthest-side", "farthest-corner", "sides"])
        let boxes: [W3C.CSS.OffsetPath.CoordBox] = [.borderBox, .paddingBox, .contentBox, .fillBox, .strokeBox, .viewBox]
        #expect(boxes.map(\.description) == ["border-box", "padding-box", "content-box", "fill-box", "stroke-box", "view-box"])
    }

    @Test func `the anchor`() {
        #expect(W3C.CSS.OffsetAnchor.lengthPercentage(.px(10)).description == "10px")
        #expect(W3C.CSS.OffsetAnchor.auto.description == "auto")
        #expect(W3C.CSS.OffsetAnchor.topLeft.description == "top left")
    }

    @Test func `the distance`() {
        let value: Double = 25
        let half: Double = 1.5
        #expect(W3C.CSS.OffsetDistance.percentage(value).description == "25%")
        #expect(W3C.CSS.OffsetDistance.px(value).description == "25px")
        #expect(W3C.CSS.OffsetDistance.em(half).description == "1.5em")
        #expect(W3C.CSS.OffsetDistance.rem(half).description == "1.5rem")
        let whole: W3C.CSS.OffsetDistance = 10
        let fraction: W3C.CSS.OffsetDistance = 2.5
        #expect(whole.description == "10px")
        #expect(fraction.description == "2.5px")
    }

    @Test func `the position`() {
        #expect(W3C.CSS.OffsetPosition(W3C.CSS.Position.center).description == "center")
        #expect(W3C.CSS.OffsetPosition.offsets(.left, .px(10), .top, .px(20)).description == "left 10px top 20px")
        #expect(W3C.CSS.OffsetPosition.offset(.left, .px(10)).description == "left 10px")
        #expect(W3C.CSS.OffsetPosition.lengthPercentage(.px(10)).description == "10px")
        #expect(W3C.CSS.OffsetPosition.normal.description == "normal")
    }

    @Test func `the rotation`() {
        let degrees: Double = 45
        #expect(W3C.CSS.OffsetRotate.autoDeg(degrees).description == "auto 45deg")
        #expect(W3C.CSS.OffsetRotate.auto.description == "auto")
        #expect(W3C.CSS.OffsetRotate.reverse.description == "reverse")
        let whole: W3C.CSS.OffsetRotate = 90
        let fraction: W3C.CSS.OffsetRotate = 22.5
        #expect(whole.description == "90deg")
        #expect(fraction.description == "22.5deg")
    }
}
