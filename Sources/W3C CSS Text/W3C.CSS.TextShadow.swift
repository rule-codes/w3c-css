public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextShadow: Property {

        case none

        case shadow(TextShadowValue)

        case shadows([TextShadowValue])

        case global(Global)

        public init(_ shadow: TextShadowValue) {
            self = .shadow(shadow)
        }

        public init(_ shadows: [TextShadowValue]) {
            self =
                if shadows.isEmpty {
                    .none
                } else if shadows.count == 1 {
                    .shadow(shadows[0])
                } else {
                    .shadows(shadows)
                }
        }

        public init(_ shadows: TextShadowValue...) {
            self.init(shadows)
        }
    }
}

extension W3C.CSS.TextShadow {
    public static let property: String = "text-shadow"
}

extension W3C.CSS.TextShadow {

    public static func shadow(
        offsetX: Double,
        offsetY: Double,
        blurRadius: Double? = nil,
        color: W3C.CSS.Color? = nil
    ) -> W3C.CSS.TextShadow {
        .shadow(
            W3C.CSS.TextShadowValue(
                offsetX: .px(offsetX),
                offsetY: .px(offsetY),
                blurRadius: blurRadius.map { .px($0) },
                color: color
            )
        )
    }

}

extension W3C.CSS.TextShadowValue: CustomStringConvertible {

    public var description: String {
        var result = ""

        result += "\(offsetX) \(offsetY)"

        if let blurRadius {
            result += " \(blurRadius)"
        }

        if let color {
            result += " \(color)"
        }

        return result
    }
}

extension W3C.CSS.TextShadow: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .shadow(let shadow):
            return shadow.description

        case .shadows(let shadows):
            return W3C.CSS.Serialization.joined(shadows, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}
