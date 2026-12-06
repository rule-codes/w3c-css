public import Geometry
public import Linear
public import W3C

extension W3C.CSS {
    /// The coordinate space of CSS: x grows to the right and y grows down, in CSS pixels.
    public enum Space {}
}

extension W3C.CSS {

    public typealias AffineTransform = Linear<Double, W3C.CSS.Space>.Matrix<3, 3>
}
