public import Geometry
public import W3C

extension W3C.CSS {

    public enum Space {}

    public typealias Geometry = Geometry::Geometry<Double, W3C.CSS.Space>
}

extension W3C.CSS {

    public typealias Circle = W3C.CSS.Geometry.Circle

    public typealias Rectangle = W3C.CSS.Geometry.Rectangle

    public typealias Ellipse = W3C.CSS.Geometry.Ellipse

    public typealias Segment = W3C.CSS.Geometry.Line.Segment

    @available(*, deprecated, renamed: "Segment")
    public typealias Line = W3C.CSS.Segment

    public typealias Polygon = W3C.CSS.Geometry.Polygon

    public typealias Path = W3C.CSS.Geometry.Path

    public typealias Arc = W3C.CSS.Geometry.Arc

    public typealias Bezier = W3C.CSS.Geometry.Bezier

    public typealias Triangle = W3C.CSS.Geometry.Triangle
}

extension W3C.CSS {

    public typealias Dx = W3C.CSS.Geometry.Dx

    public typealias Dy = W3C.CSS.Geometry.Dy

    public typealias Radius = W3C.CSS.Geometry.Radius

    public typealias Vector = W3C.CSS.Geometry.Vector<2>
}

extension W3C.CSS {

    public typealias AffineTransform = Linear<Double, W3C.CSS.Space>.Matrix<3, 3>
}

extension W3C.CSS {

    public typealias Insets = W3C.CSS.Geometry.Insets

    @available(*, deprecated, renamed: "Insets")
    public typealias EdgeInsets = W3C.CSS.Insets
}
