public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Clip: Property {

        case auto

        case rect(ClipRect)

        case global(Global)
    }
}

extension W3C.CSS.Clip {
    public static let property: String = "clip"
}

extension W3C.CSS.ClipValue: CustomStringConvertible {
    public var description: String {
        switch self {
        case .length(let length):
            return length.description

        case .auto:
            return "auto"
        }
    }
}

extension W3C.CSS.ClipRect: CustomStringConvertible {
    public var description: String {
        W3C.CSS.Serialization.function("rect") { text in
            text += top.description
            W3C.CSS.Serialization.append(right.description, after: ", ", to: &text)
            W3C.CSS.Serialization.append(bottom.description, after: ", ", to: &text)
            W3C.CSS.Serialization.append(left.description, after: ", ", to: &text)
        }
    }
}

extension W3C.CSS.Clip: CustomStringConvertible {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .rect(let rect):
            return rect.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Clip {

    public static func rect(
        top: W3C.CSS.ClipValue,
        right: W3C.CSS.ClipValue,
        bottom: W3C.CSS.ClipValue,
        left: W3C.CSS.ClipValue
    ) -> W3C.CSS.Clip {
        .rect(W3C.CSS.ClipRect(top: top, right: right, bottom: bottom, left: left))
    }

    public static func rect(top: Double, right: Double, bottom: Double, left: Double) -> W3C.CSS.Clip {
        .rect(W3C.CSS.ClipRect(top: top, right: right, bottom: bottom, left: left))
    }
}
