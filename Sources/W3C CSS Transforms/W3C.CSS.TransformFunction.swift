public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum TransformFunction: Sendable, Hashable {

        case matrix(a: Number, b: Number, c: Number, d: Number, tx: Number, ty: Number)

        case matrix3d(values: [Number])

        case perspective(Length)

        case rotate(Angle)

        case rotate3d(x: Number, y: Number, z: Number, angle: Angle)

        case rotateX(Angle)

        case rotateY(Angle)

        case rotateZ(Angle)

        case scale(sx: NumberPercentage, sy: NumberPercentage? = nil)

        case scale3d(sx: Number, sy: Number, sz: Number)

        case scaleX(Number)

        case scaleY(Number)

        case scaleZ(Number)

        case skew(Angle, Angle? = nil)

        case skewX(Angle)

        case skewY(Angle)

        case translate(LengthPercentage, LengthPercentage? = nil)

        case translate3d(LengthPercentage, LengthPercentage, Length)

        case translateX(LengthPercentage)

        case translateY(LengthPercentage)

        case translateZ(Length)
    }
}

extension W3C.CSS.TransformFunction {

    public static func scale(_ sx: W3C.CSS.NumberPercentage, _ sy: W3C.CSS.NumberPercentage? = nil) -> Self {
        .scale(sx: sx, sy: sy)
    }

    public static func scale(_ percentage: W3C.CSS.Percentage) -> Self {
        .scale(sx: .percentage(percentage))
    }

    public static func scale(_ number: W3C.CSS.Number) -> Self {
        .scale(sx: .number(number))
    }

    public static func scale(_ value: Double) -> Self {
        .scale(sx: .number(W3C.CSS.Number(value)))
    }

    public static func scale(_ value: some BinaryInteger) -> Self {
        .scale(sx: .number(W3C.CSS.Number(value)))
    }

    public static func matrix(
        a: Double,
        b: Double,
        c: Double,
        d: Double,
        tx: Double,
        ty: Double
    ) -> Self {
        .matrix(
            a: W3C.CSS.Number(a),
            b: W3C.CSS.Number(b),
            c: W3C.CSS.Number(c),
            d: W3C.CSS.Number(d),
            tx: W3C.CSS.Number(tx),
            ty: W3C.CSS.Number(ty)
        )
    }

    public static func matrix(a: some BinaryInteger, b: some BinaryInteger, c: some BinaryInteger, d: some BinaryInteger, tx: some BinaryInteger, ty: some BinaryInteger) -> Self {
        .matrix(
            a: W3C.CSS.Number(a),
            b: W3C.CSS.Number(b),
            c: W3C.CSS.Number(c),
            d: W3C.CSS.Number(d),
            tx: W3C.CSS.Number(tx),
            ty: W3C.CSS.Number(ty)
        )
    }

    public static func rotate3d(x: Double, y: Double, z: Double, angle: W3C.CSS.Angle) -> Self {
        .rotate3d(x: W3C.CSS.Number(x), y: W3C.CSS.Number(y), z: W3C.CSS.Number(z), angle: angle)
    }

    public static func rotate3d(x: some BinaryInteger, y: some BinaryInteger, z: some BinaryInteger, angle: W3C.CSS.Angle) -> Self {
        .rotate3d(x: W3C.CSS.Number(x), y: W3C.CSS.Number(y), z: W3C.CSS.Number(z), angle: angle)
    }

    public static func scale3d(sx: Double, sy: Double, sz: Double) -> Self {
        .scale3d(sx: W3C.CSS.Number(sx), sy: W3C.CSS.Number(sy), sz: W3C.CSS.Number(sz))
    }

    public static func scale3d(sx: some BinaryInteger, sy: some BinaryInteger, sz: some BinaryInteger) -> Self {
        .scale3d(sx: W3C.CSS.Number(sx), sy: W3C.CSS.Number(sy), sz: W3C.CSS.Number(sz))
    }

    public static func scaleX(_ factor: Double) -> Self {
        .scaleX(W3C.CSS.Number(factor))
    }

    public static func scaleX(_ factor: some BinaryInteger) -> Self {
        .scaleX(W3C.CSS.Number(factor))
    }

    public static func scaleY(_ factor: Double) -> Self {
        .scaleY(W3C.CSS.Number(factor))
    }

    public static func scaleY(_ factor: some BinaryInteger) -> Self {
        .scaleY(W3C.CSS.Number(factor))
    }

    public static func scaleZ(_ factor: Double) -> Self {
        .scaleZ(W3C.CSS.Number(factor))
    }

    public static func scaleZ(_ factor: some BinaryInteger) -> Self {
        .scaleZ(W3C.CSS.Number(factor))
    }
}

extension W3C.CSS.TransformFunction: CustomStringConvertible {

    public var description: String {
        switch self {
        case .matrix(let a, let b, let c, let d, let tx, let ty):
            return W3C.CSS.Serialization.function("matrix") { text in
                text += a.description
                W3C.CSS.Serialization.append(b.description, after: ", ", to: &text)
                W3C.CSS.Serialization.append(c.description, after: ", ", to: &text)
                W3C.CSS.Serialization.append(d.description, after: ", ", to: &text)
                W3C.CSS.Serialization.append(tx.description, after: ", ", to: &text)
                W3C.CSS.Serialization.append(ty.description, after: ", ", to: &text)
            }

        case .matrix3d(let values):
            let valuesString = W3C.CSS.Serialization.joined(values, separator: ", ")
            return "matrix3d(\(valuesString))"

        case .perspective(let distance):
            return "perspective(\(distance))"

        case .rotate(let angle):
            return "rotate(\(angle))"

        case .rotate3d(let x, let y, let z, let angle):
            return "rotate3d(\(x), \(y), \(z), \(angle))"

        case .rotateX(let angle):
            return "rotateX(\(angle))"

        case .rotateY(let angle):
            return "rotateY(\(angle))"

        case .rotateZ(let angle):
            return "rotateZ(\(angle))"

        case .scale(let sx, let sy):
            guard let sy else {
                return "scale(\(sx))"
            }
            return "scale(\(sx), \(sy))"

        case .scale3d(let sx, let sy, let sz):
            return "scale3d(\(sx), \(sy), \(sz))"

        case .scaleX(let factor):
            return "scaleX(\(factor))"

        case .scaleY(let factor):
            return "scaleY(\(factor))"

        case .scaleZ(let factor):
            return "scaleZ(\(factor))"

        case .skew(let angleX, let angleY):
            guard let angleY else {
                return "skew(\(angleX))"
            }
            return "skew(\(angleX), \(angleY))"

        case .skewX(let angle):
            return "skewX(\(angle))"

        case .skewY(let angle):
            return "skewY(\(angle))"

        case .translate(let tx, let ty):
            guard let ty else {
                return "translate(\(tx))"
            }
            return "translate(\(tx), \(ty))"

        case .translate3d(let tx, let ty, let tz):
            return "translate3d(\(tx), \(ty), \(tz))"

        case .translateX(let distance):
            return "translateX(\(distance))"

        case .translateY(let distance):
            return "translateY(\(distance))"

        case .translateZ(let distance):
            return "translateZ(\(distance))"
        }
    }
}

extension W3C.CSS.TransformFunction {

    public static let identity = W3C.CSS.TransformFunction.matrix(a: 1, b: 0, c: 0, d: 1, tx: 0, ty: 0)

    public static func translate(_ distance: W3C.CSS.LengthPercentage) -> W3C.CSS.TransformFunction {
        return .translate(distance, distance)
    }

    public static func translate(_ x: W3C.CSS.Length, _ y: W3C.CSS.Length) -> W3C.CSS.TransformFunction {
        return Self.translate(W3C.CSS.LengthPercentage.length(x), W3C.CSS.LengthPercentage.length(y))
    }

    public static func translatePercent(_ x: W3C.CSS.Percentage, _ y: W3C.CSS.Percentage) -> W3C.CSS.TransformFunction {
        return .translate(.percentage(x), .percentage(y))
    }

    public static func translate(_ x: some BinaryInteger, _ y: some BinaryInteger) -> W3C.CSS.TransformFunction {
        return Self.translate(W3C.CSS.Length.px(Double(x)), W3C.CSS.Length.px(Double(y)))
    }

    public static func translateX(_ distance: W3C.CSS.Length) -> Self {
        .translateX(W3C.CSS.LengthPercentage.length(distance))
    }

    public static func translateY(_ distance: W3C.CSS.Length) -> Self {
        .translateY(W3C.CSS.LengthPercentage.length(distance))
    }

    public static func translate3d(_ x: W3C.CSS.Length, _ y: W3C.CSS.Length, _ z: W3C.CSS.Length) -> Self {
        .translate3d(W3C.CSS.LengthPercentage.length(x), W3C.CSS.LengthPercentage.length(y), z)
    }
}
