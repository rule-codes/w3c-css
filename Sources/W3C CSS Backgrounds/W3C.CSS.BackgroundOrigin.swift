public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundOrigin: Property {

        case borderBox

        case paddingBox

        case contentBox

        case multiple([BackgroundOrigin])

        case global(Global)
    }
}

extension W3C.CSS.BackgroundOrigin {
    public static let property: String = "background-origin"
}

extension W3C.CSS.BackgroundOrigin: CustomStringConvertible {

    public var description: String {
        switch self {
        case .borderBox:
            return "border-box"

        case .paddingBox:
            return "padding-box"

        case .contentBox:
            return "content-box"

        case .multiple(let origins):
            return W3C.CSS.Serialization.joined(origins, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundOrigin {

    public static let `default` = W3C.CSS.BackgroundOrigin.paddingBox

    public static func values(_ origins: [W3C.CSS.BackgroundOrigin]) -> W3C.CSS.BackgroundOrigin {
        if origins.count == 1, case let origin = origins[0] {
            return origin
        }
        return .multiple(origins)
    }

    public static func values(_ origins: W3C.CSS.BackgroundOrigin...) -> W3C.CSS.BackgroundOrigin {
        values(origins)
    }
}
