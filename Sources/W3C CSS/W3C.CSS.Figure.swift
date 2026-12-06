public import Geometry

extension W3C.CSS {
    /// A figure of CSS space as CSS writes it: the basic shapes of `clip-path`, `inset()` and `xywh()`.
    public struct Figure<Value> {
        @usableFromInline
        let value: Value

        @inlinable
        init(_ value: Value) {
            self.value = value
        }
    }
}

extension Geometry.Ball where N == 2, Scalar == Double, Space == W3C.CSS.Space {
    /// This circle as CSS writes it.
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry.Orthotope where N == 2, Scalar == Double, Space == W3C.CSS.Space {
    /// This rectangle as CSS writes it.
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry.Ellipse where Scalar == Double, Space == W3C.CSS.Space {
    /// This ellipse as CSS writes it.
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry.Polygon where Scalar == Double, Space == W3C.CSS.Space {
    /// This polygon as CSS writes it.
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}

extension Geometry.Path where Scalar == Double, Space == W3C.CSS.Space {
    /// This path as CSS writes it.
    public var css: W3C.CSS.Figure<Self> { W3C.CSS.Figure(self) }
}
