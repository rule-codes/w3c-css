public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextEmphasis: Property {

        case config(Configuration)

        case global(Global)

        public init(style: TextEmphasisStyle, color: TextEmphasisColor? = nil) {
            self =
                if case .global(let global) = style {
                    .global(global)
                } else {
                    .config(Configuration(style: style, color: color))
                }
        }

        public init(shape: EmphasisShape, fill: EmphasisFill = .filled, color: TextEmphasisColor? = nil) {
            self = .config(Configuration(style: .shape(shape, fill), color: color))
        }

        public init(string: W3C.CSSOM.String, color: TextEmphasisColor? = nil) {
            self = .config(Configuration(style: .string(string), color: color))
        }
    }
}

extension W3C.CSS.TextEmphasis {
    public static let property: String = "text-emphasis"
}

extension W3C.CSS.TextEmphasis {
}

extension W3C.CSS.TextEmphasis.Configuration {

    public var description: String {
        if let color {
            return "\(style) \(color)"
        }

        return style.description
    }
}

extension W3C.CSS.TextEmphasis: CustomStringConvertible {

    public var description: String {
        switch self {
        case .config(let config):
            return config.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextEmphasis {

    public static var none: W3C.CSS.TextEmphasis {
        .config(Configuration(style: .none))
    }

    public static func filledDot(color: W3C.CSS.TextEmphasisColor? = nil) -> W3C.CSS.TextEmphasis {
        .config(Configuration(style: .filledDot, color: color))
    }

    public static func filledCircle(color: W3C.CSS.TextEmphasisColor? = nil) -> W3C.CSS.TextEmphasis {
        .config(Configuration(style: .filledCircle, color: color))
    }

    public static func filledTriangle(color: W3C.CSS.TextEmphasisColor? = nil) -> W3C.CSS.TextEmphasis {
        .config(Configuration(style: .filledTriangle, color: color))
    }

    public static func character(_ char: String, color: W3C.CSS.TextEmphasisColor? = nil) -> W3C.CSS.TextEmphasis {
        .config(Configuration(style: .string(.init(char)), color: color))
    }
}
