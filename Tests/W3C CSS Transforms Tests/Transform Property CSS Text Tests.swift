import Testing
import W3C_CSS
import W3C_CSS_Transforms
import W3C_CSS_Values

@Suite struct `Transform Property CSS Text Tests` {
    @Test func `a perspective is none or a length`() {
        let whole: W3C.CSS.Perspective = 800
        let fraction: W3C.CSS.Perspective = 2.5
        #expect(whole.description == "800px")
        #expect(fraction.description == "2.5px")
        #expect(W3C.CSS.Perspective.none.description == "none")
        #expect(W3C.CSS.Perspective.global(.inherit).description == "inherit")
    }

    @Test func `a perspective origin is a position`() {
        let x: W3C.CSS.LengthPercentage = .length(.px(10))
        let y: W3C.CSS.LengthPercentage = .percentage(W3C.CSS.Percentage(50))
        let keyword: W3C.CSS.Position.Keyword = .left
        #expect(W3C.CSS.PerspectiveOrigin.horizontal(x).description == "10px")
        #expect(W3C.CSS.PerspectiveOrigin.horizontal(keyword).description == "left")
        #expect(W3C.CSS.PerspectiveOrigin.at(x, y).description == "10px 50%")
        #expect(W3C.CSS.PerspectiveOrigin.global(.unset).description == "unset")
    }

    @Test func `rotate names an axis or a vector before its angle`() {
        #expect(W3C.CSS.Rotate.none.description == "none")
        #expect(W3C.CSS.Rotate.z(.deg(45)).description == "45deg")
        #expect(W3C.CSS.Rotate.axis(.x, .deg(45)).description == "x 45deg")
        #expect(W3C.CSS.Rotate.vector(1, 1, 0, .turn(0.5)).description == "1 1 0 0.5turn")
        #expect(W3C.CSS.Rotate.global(.inherit).description == "inherit")
    }

    @Test func `scale takes up to three factors`() {
        let whole: W3C.CSS.Scale = 2
        let fraction: W3C.CSS.Scale = 1.5
        #expect(whole.description == "2")
        #expect(fraction.description == "1.5")
        #expect(W3C.CSS.Scale.none.description == "none")
        #expect(W3C.CSS.Scale.xy(2, 0.5).description == "2 0.5")
        #expect(W3C.CSS.Scale.xyz(1, 2, 3).description == "1 2 3")
        #expect(W3C.CSS.Scale.global(.revert).description == "revert")
    }

    @Test func `translate takes up to three distances`() {
        let x: W3C.CSS.LengthPercentage = .length(.px(10))
        let y: W3C.CSS.LengthPercentage = .percentage(W3C.CSS.Percentage(50))
        #expect(W3C.CSS.Translate.none.description == "none")
        #expect(W3C.CSS.Translate.x(x).description == "10px")
        #expect(W3C.CSS.Translate.xy(x: x, y: y).description == "10px 50%")
        #expect(W3C.CSS.Translate.xyz(x: x, y: y, z: .px(5)).description == "10px 50% 5px")
        #expect(W3C.CSS.Translate.global(.initial).description == "initial")
    }

    @Test func `transform builds each matrix, perspective and rotate function`() {
        #expect(W3C.CSS.Transform.matrix(a: 1, b: 0, c: 0, d: 1, tx: 10, ty: 20).description == "matrix(1, 0, 0, 1, 10, 20)")
        #expect(
            W3C.CSS.Transform.matrix3d([1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 10, 20, 30, 1]).description
                == "matrix3d(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 10, 20, 30, 1)"
        )
        #expect(W3C.CSS.Transform.perspective(.px(500)).description == "perspective(500px)")
        #expect(W3C.CSS.Transform.rotate3d(x: 1, y: 1, z: 0, angle: .deg(45)).description == "rotate3d(1, 1, 0, 45deg)")
        #expect(W3C.CSS.Transform.rotateX(.deg(10)).description == "rotateX(10deg)")
        #expect(W3C.CSS.Transform.rotateY(.deg(20)).description == "rotateY(20deg)")
        #expect(W3C.CSS.Transform.rotateZ(.deg(30)).description == "rotateZ(30deg)")
    }

    @Test func `transform builds each scale and skew function`() {
        #expect(W3C.CSS.Transform.scale(2).description == "scale(2)")
        #expect(W3C.CSS.Transform.scale(2, 3).description == "scale(2, 3)")
        #expect(W3C.CSS.Transform.scale3d(x: 1, y: 2, z: 3).description == "scale3d(1, 2, 3)")
        #expect(W3C.CSS.Transform.scaleX(2).description == "scaleX(2)")
        #expect(W3C.CSS.Transform.scaleY(3).description == "scaleY(3)")
        #expect(W3C.CSS.Transform.scaleZ(4).description == "scaleZ(4)")
        #expect(W3C.CSS.Transform.skew(.deg(10)).description == "skew(10deg)")
        #expect(W3C.CSS.Transform.skew(.deg(10), .deg(20)).description == "skew(10deg, 20deg)")
        #expect(W3C.CSS.Transform.skewX(.deg(10)).description == "skewX(10deg)")
        #expect(W3C.CSS.Transform.skewY(.deg(20)).description == "skewY(20deg)")
    }

    @Test func `transform builds each translate function`() {
        let x: W3C.CSS.LengthPercentage = .length(.px(10))
        let y: W3C.CSS.LengthPercentage = .percentage(W3C.CSS.Percentage(50))
        #expect(W3C.CSS.Transform.translate(x).description == "translate(10px)")
        #expect(W3C.CSS.Transform.translate(x, y).description == "translate(10px, 50%)")
        #expect(W3C.CSS.Transform.translate3d(x: x, y: y, z: .px(5)).description == "translate3d(10px, 50%, 5px)")
        #expect(W3C.CSS.Transform.translateX(x).description == "translateX(10px)")
        #expect(W3C.CSS.Transform.translateY(y).description == "translateY(50%)")
        #expect(W3C.CSS.Transform.translateZ(.px(5)).description == "translateZ(5px)")
    }

    @Test func `a transform box names its reference box`() {
        #expect(W3C.CSS.TransformBox.content().description == "content-box")
        #expect(W3C.CSS.TransformBox.border().description == "border-box")
        #expect(W3C.CSS.TransformBox.svgBoundingBox().description == "fill-box")
        #expect(W3C.CSS.TransformBox.svgViewport().description == "view-box")
        #expect(W3C.CSS.TransformBox.strokeBox.description == "stroke-box")
        #expect(W3C.CSS.TransformBox.global(.inherit).description == "inherit")
    }

    @Test func `a transform style is flat or preserve-3d`() {
        #expect(W3C.CSS.TransformStyle.create3DScene().description == "preserve-3d")
        #expect(W3C.CSS.TransformStyle.flatten().description == "flat")
        #expect(W3C.CSS.TransformStyle.global(.inherit).description == "inherit")
    }
}
