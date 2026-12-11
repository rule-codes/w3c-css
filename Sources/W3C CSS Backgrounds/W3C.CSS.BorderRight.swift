public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderRight: Property {

        case properties(Properties)

        case global(Global)

        public init(_ style: LineStyle) {
            self = .properties(Properties(style: style))
        }

        public init(_ width: BorderWidth, _ style: LineStyle) {
            self = .properties(Properties(width: width, style: style))
        }

        public init(_ style: LineStyle, _ color: W3C.CSS.Color) {
            self = .properties(Properties(style: style, color: color))
        }

        public init(_ width: BorderWidth, _ style: LineStyle, _ color: W3C.CSS.Color) {
            self = .properties(Properties(width: width, style: style, color: color))
        }

        public init(width: BorderWidth? = nil, style: LineStyle? = nil, color: Color? = nil) {
            self = .properties(Properties(width: width, style: style, color: color))
        }
    }
}

extension W3C.CSS.BorderRight {
}

extension W3C.CSS.BorderRight.Properties {

    public var description: String {
        var parts: [String] = []

        if let width {
            parts.append(width.description)
        }

        if let style {
            parts.append(style.description)
        }

        if let color {
            parts.append(color.description)
        }

        return parts.joined(separator: " ")
    }
}

extension W3C.CSS.BorderRight: CustomStringConvertible {

    public var description: String {
        switch self {
        case .properties(let properties):
            return properties.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderRight {
    public static let property: String = "border-right"

    public static let none = W3C.CSS.BorderRight(.none)

    public static let hidden = W3C.CSS.BorderRight(.hidden)

    public static let solid = W3C.CSS.BorderRight(.solid)

    public static let dotted = W3C.CSS.BorderRight(.dotted)

    public static let dashed = W3C.CSS.BorderRight(.dashed)

    public static let double = W3C.CSS.BorderRight(.double)

    public static let groove = W3C.CSS.BorderRight(.groove)

    public static let ridge = W3C.CSS.BorderRight(.ridge)

    public static let inset = W3C.CSS.BorderRight(.inset)

    public static let outset = W3C.CSS.BorderRight(.outset)

    public static func thin(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderRight {
        .properties(Properties(width: .thin, style: style))
    }

    public static func medium(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderRight {
        .properties(Properties(width: .medium, style: style))
    }

    public static func thick(_ style: W3C.CSS.LineStyle) -> W3C.CSS.BorderRight {
        .properties(Properties(width: .thick, style: style))
    }
}
