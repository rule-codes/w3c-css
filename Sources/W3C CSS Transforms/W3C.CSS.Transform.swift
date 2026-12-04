public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum Transform: Property {

        case none

        case function(TransformFunction)

        case compound([TransformFunction])

        case global(Global)
    }
}

extension W3C.CSS.Transform {
    public static let property: String = "transform"
}

extension W3C.CSS.Transform {

    public static func matrix(
        a: W3C.CSS.Number,
        b: W3C.CSS.Number,
        c: W3C.CSS.Number,
        d: W3C.CSS.Number,
        tx: W3C.CSS.Number,
        ty: W3C.CSS.Number
    ) -> W3C.CSS.Transform {
        .function(.matrix(a: a, b: b, c: c, d: d, tx: tx, ty: ty))
    }

    public static func matrix3d(_ values: [W3C.CSS.Number]) -> W3C.CSS.Transform {
        .function(.matrix3d(values: values))
    }

    public static func perspective(_ distance: W3C.CSS.Length) -> W3C.CSS.Transform {
        .function(.perspective(distance))
    }

    public static func rotate(_ angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.rotate(angle))
    }

    public static func rotate3d(x: W3C.CSS.Number, y: W3C.CSS.Number, z: W3C.CSS.Number, angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.rotate3d(x: x, y: y, z: z, angle: angle))
    }

    public static func rotateX(_ angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.rotateX(angle))
    }

    public static func rotateY(_ angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.rotateY(angle))
    }

    public static func rotateZ(_ angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.rotateZ(angle))
    }

    public static func scale(_ sx: W3C.CSS.NumberPercentage, _ sy: W3C.CSS.NumberPercentage? = nil) -> W3C.CSS.Transform {
        .function(.scale(sx, sy))
    }

    public static func scale3d(x: W3C.CSS.Number, y: W3C.CSS.Number, z: W3C.CSS.Number) -> W3C.CSS.Transform {
        .function(.scale3d(sx: x, sy: y, sz: z))
    }

    public static func scaleX(_ factor: W3C.CSS.Number) -> W3C.CSS.Transform {
        .function(.scaleX(factor))
    }

    public static func scaleY(_ factor: W3C.CSS.Number) -> W3C.CSS.Transform {
        .function(.scaleY(factor))
    }

    public static func scaleZ(_ factor: W3C.CSS.Number) -> W3C.CSS.Transform {
        .function(.scaleZ(factor))
    }

    public static func skew(_ angleX: W3C.CSS.Angle, _ angleY: W3C.CSS.Angle? = nil) -> W3C.CSS.Transform {
        .function(.skew(angleX, angleY))
    }

    public static func skewX(_ angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.skewX(angle))
    }

    public static func skewY(_ angle: W3C.CSS.Angle) -> W3C.CSS.Transform {
        .function(.skewY(angle))
    }

    public static func translate(_ tx: W3C.CSS.LengthPercentage, _ ty: W3C.CSS.LengthPercentage? = nil) -> W3C.CSS.Transform {
        .function(.translate(tx, ty))
    }

    public static func translate3d(x: W3C.CSS.LengthPercentage, y: W3C.CSS.LengthPercentage, z: W3C.CSS.Length) -> W3C.CSS.Transform {
        .function(.translate3d(x, y, z))
    }

    public static func translateX(_ distance: W3C.CSS.LengthPercentage) -> W3C.CSS.Transform {
        .function(.translateX(distance))
    }

    public static func translateY(_ distance: W3C.CSS.LengthPercentage) -> W3C.CSS.Transform {
        .function(.translateY(distance))
    }

    public static func translateZ(_ distance: W3C.CSS.Length) -> W3C.CSS.Transform {
        .function(.translateZ(distance))
    }
}

extension W3C.CSS.Transform: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .function(let function):
            return function.description

        case .compound(let functions):
            return functions.map { $0.description }.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Transform {

    /// The functions of both, in order. `none` adds nothing; a CSS-wide keyword stands for the whole value
    /// and wins over functions, the right-hand one where both are keywords.
    public static func + (lhs: W3C.CSS.Transform, rhs: W3C.CSS.Transform) -> W3C.CSS.Transform {
        switch (lhs, rhs) {
        case (_, .global): return rhs
        case (.global, _): return lhs
        case (.none, _): return rhs
        case (_, .none): return lhs
        default: return .compound(transformFunctions(from: lhs) + transformFunctions(from: rhs))
        }
    }

    private static func transformFunctions(from transform: W3C.CSS.Transform) -> [W3C.CSS.TransformFunction] {
        switch transform {
        case .none:
            return []

        case .function(let function):
            return [function]

        case .compound(let functions):
            return functions

        case .global:
            return []
        }
    }
}
