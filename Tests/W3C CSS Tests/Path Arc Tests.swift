import Geometry
import Testing
import W3C_CSS

@Suite struct `Arc Tests` {
    typealias Plane = Geometry<Double, W3C.CSS.Space>

    @Test func `an arc is an SVG arc, not a straight line`() {
        let quarter = Plane.Arc.quadrant(center: .init(x: 0, y: 0), radius: 10)
        let path = Plane.Path(subpaths: [.init(start: quarter.point(at: 0), segments: [.arc(quarter)])])
        // The end point's x is cos(π/2), zero up to rounding.
        #expect(path.css.clipPath.hasPrefix(#"path("M 10 0 A 10 10 0 0 1 0"#))
        #expect(path.css.clipPath.hasSuffix(#" 10")"#))
    }

    @Test func `a full circle is drawn as two halves`() {
        let circle = Plane.Arc.circle(center: .init(x: 0, y: 0), radius: 10)
        let path = Plane.Path(subpaths: [.init(start: circle.point(at: 0), segments: [.arc(circle)])])
        let commands = path.css.clipPath.split(separator: " A ").map(String.init)
        #expect(commands.count == 3)
        #expect(commands[1].hasPrefix("10 10 0 0 1 -10 "))
        #expect(commands[2].hasPrefix("10 10 0 0 1 10 "))
    }
}
