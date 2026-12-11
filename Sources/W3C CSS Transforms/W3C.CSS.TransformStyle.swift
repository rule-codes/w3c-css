public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TransformStyle: Property {

        case flat

        case preserve3D

        case global(Global)
    }
}

extension W3C.CSS.TransformStyle {
    public static let property: String = "transform-style"
}

extension W3C.CSS.TransformStyle: CustomStringConvertible {

    public var description: String {
        switch self {
        case .flat:
            return "flat"

        case .preserve3D:
            return "preserve-3d"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TransformStyle {

    public static let defaultValue: W3C.CSS.TransformStyle = .flat

    public static func create3DScene() -> W3C.CSS.TransformStyle {
        .preserve3D
    }

    public static func flatten() -> W3C.CSS.TransformStyle {
        .flat
    }
}
