public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskOrigin: Property {

        case borderBox

        case paddingBox

        case contentBox

        case fillBox

        case strokeBox

        case viewBox

        case multiple([Origin])

        case global(Global)
    }
}

extension W3C.CSS.MaskOrigin {
    public static let property: String = "mask-origin"

}

extension W3C.CSS.MaskOrigin: CustomStringConvertible {

    public var description: String {
        switch self {
        case .borderBox:
            return "border-box"

        case .paddingBox:
            return "padding-box"

        case .contentBox:
            return "content-box"

        case .fillBox:
            return "fill-box"

        case .strokeBox:
            return "stroke-box"

        case .viewBox:
            return "view-box"

        case .multiple(let origins):
            return W3C.CSS.Serialization.joined(origins, separator: ", ") { origin in origin.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskOrigin {

    public static let `default` = W3C.CSS.MaskOrigin.borderBox

    public static func values(_ origins: [Origin]) -> W3C.CSS.MaskOrigin {
        if origins.count == 1 {
            switch origins[0] {
            case .borderBox: return .borderBox
            case .paddingBox: return .paddingBox
            case .contentBox: return .contentBox
            case .fillBox: return .fillBox
            case .strokeBox: return .strokeBox
            case .viewBox: return .viewBox
            }
        }
        return .multiple(origins)
    }

    public static func values(_ origins: Origin...) -> W3C.CSS.MaskOrigin {
        values(origins)
    }
}
