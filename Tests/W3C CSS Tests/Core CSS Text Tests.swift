import Geometry
import Testing
import W3C_CSS

@Suite struct `Core CSS Text Tests` {
    typealias Plane = Geometry<Double, W3C.CSS.Space>

    @Test func `keyword properties write their keywords`() {
        let visibility: [W3C.CSS.BackfaceVisibility] = [.visible, .hidden, .global(.unset)]
        #expect(visibility.map(\.description) == ["visible", "hidden", "unset"])

        let breaks: [W3C.CSS.BoxDecorationBreak] = [.slice, .clone, .global(.initial)]
        #expect(breaks.map(\.description) == ["slice", "clone", "initial"])

        let bidi: [W3C.CSS.UnicodeBidi] = [.normal, .embed, .bidiOverride, .isolate, .isolateOverride, .plaintext, .global(.revert)]
        #expect(bidi.map(\.description) == ["normal", "embed", "bidi-override", "isolate", "isolate-override", "plaintext", "revert"])
    }

    @Test func `a baseline position names which baseline`() {
        #expect(W3C.CSS.BaselinePosition.baseline(W3C.CSS.BaselinePosition.FirstLast.first).description == "first baseline")
        #expect(W3C.CSS.BaselinePosition.baseline(W3C.CSS.BaselinePosition.FirstLast.last).description == "last baseline")
    }

    @Test func `quote pairs write opening and closing strings`() {
        #expect(W3C.CSS.Quotes.singleQuotes.description == #""'" "'""#)
        #expect(W3C.CSS.Quotes.englishNestedQuotes.description == #""\"" "\"" "'" "'""#)
        #expect(W3C.CSS.Quotes.germanQuotes.description == #""„" "“""#)
    }

    @Test func `a declaration is serialized with its importance`() {
        var plain: [Byte] = []
        W3C.CSS.Declaration.serialize(.init(name: "color", value: "red"), into: &plain)
        #expect(String(decoding: plain, as: UTF8.self) == "color:red")

        var important: [Byte] = []
        W3C.CSS.Declaration.serialize(.init(name: "color", value: "red", isImportant: true), into: &important)
        #expect(String(decoding: important, as: UTF8.self) == "color:red!important")
    }

    @Test func `an important property keeps its name and value`() {
        let hidden = W3C.CSS.Important(W3C.CSS.BackfaceVisibility.hidden)
        #expect(W3C.CSS.Important<W3C.CSS.BackfaceVisibility>.property == "backface-visibility")
        #expect(hidden.description == "hidden")
        #expect(hidden.declaration.description == "backface-visibility:hidden!important")
        let inherited = W3C.CSS.Important<W3C.CSS.BackfaceVisibility>.global(.inherit)
        #expect(inherited.declaration.description == "backface-visibility:inherit!important")
    }

    @Test func `a property is made from a css-wide keyword`() {
        let visibility = W3C.CSS.BackfaceVisibility(W3C.CSS.Global.revertLayer)
        #expect(visibility == .global(.revertLayer))
        #expect(visibility.declaration.description == "backface-visibility:revert-layer")
    }

    @Test func `a value or a css-wide keyword`() {
        let value = W3C.CSS.WithGlobal<Int>(3)
        let keyword = W3C.CSS.WithGlobal<Int>(W3C.CSS.Global.unset)
        #expect(value.description == "3")
        #expect(keyword.description == "unset")

        let doubled: W3C.CSS.WithGlobal<Int> = value.map { number in number * 2 }
        let kept: W3C.CSS.WithGlobal<Int> = keyword.map { number in number * 2 }
        #expect(doubled.description == "6")
        #expect(kept.description == "unset")

        let replaced: W3C.CSS.WithGlobal<Int> = value.flatMap { _ in W3C.CSS.WithGlobal<Int>.global(.initial) }
        let passed: W3C.CSS.WithGlobal<Int> = keyword.flatMap { number in W3C.CSS.WithGlobal<Int>.value(number) }
        #expect(replaced.description == "initial")
        #expect(passed.description == "unset")
    }

    @Test func `a circle and an ellipse clip around their centre`() {
        let circle = Plane.Circle(center: .init(x: 20, y: 30), radius: 10)
        #expect(circle.css.clipPath?.description == "circle(10px at 20px 30px)")

        let ellipse = Plane.Ellipse(center: .init(x: 40, y: 50), semiaxes: .init(major: 30, minor: 20), orientation: .identity)
        #expect(ellipse.css.clipPath?.description == "ellipse(30px 20px at 40px 50px)")
    }

    @Test func `a polygon lists its vertices`() throws {
        let polygon = try Plane.Polygon(vertices: [.init(x: 0, y: 0), .init(x: 10, y: 0), .init(x: 0, y: 20)])
        #expect(polygon.css.clipPath.description == "polygon(0px 0px, 10px 0px, 0px 20px)")
    }

    @Test func `a rectangle is an inset from the reference box or an origin and size`() {
        let rectangle = Plane.Rectangle(llx: 10, lly: 5, urx: 40, ury: 25)
        #expect(rectangle.css.inset(referenceWidth: 100, referenceHeight: 50) == "inset(5px 60px 25px 10px)")
        #expect(rectangle.css.xywh == "xywh(10px 5px 30px 20px)")
    }
}
