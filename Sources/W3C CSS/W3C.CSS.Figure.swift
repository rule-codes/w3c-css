public import Geometry

extension W3C.CSS {
    @frozen public struct Figure<Value> {
        @usableFromInline
        let value: Value

        @inlinable
        init(_ value: Value) {
            self.value = value
        }
    }
}

extension Geometry<Double, W3C.CSS.Space>.Circle {
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry.Orthotope where N == 2, Scalar == Double, Space == W3C.CSS.Space {
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry<Double, W3C.CSS.Space>.Ellipse {
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry<Double, W3C.CSS.Space>.Polygon {
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry.Path where Scalar == Double, Space == W3C.CSS.Space {
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}
