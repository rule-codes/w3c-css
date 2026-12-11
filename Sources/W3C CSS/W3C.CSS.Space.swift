public import Linear
public import W3C

extension W3C.CSS {
    @frozen public enum Space {}
}

extension W3C.CSS {

    public typealias AffineTransform = Linear<Double, W3C.CSS.Space>.Matrix<3, 3>
}
