public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextUnderlinePosition: Property {

        case auto

        case fromFont

        case under

        case left

        case right

        case combined([TextUnderlinePositionValue])

        case global(Global)

        public init(_ values: [TextUnderlinePositionValue]) {
            if values.isEmpty {
                self = .auto
                return
            }

            if values.count == 1, let value = values.first {
                switch value {
                case .auto:
                    self = .auto

                case .fromFont:
                    self = .fromFont

                case .under:
                    self = .under

                case .left:
                    self = .left

                case .right:
                    self = .right
                }
                return
            }

            self = .combined(values)
        }

        public init(_ values: TextUnderlinePositionValue...) {
            self.init(values)
        }
    }
}

extension W3C.CSS.TextUnderlinePosition {
    public static let property: String = "text-underline-position"
}

extension W3C.CSS.TextUnderlinePositionValue {
    public var description: String {
        switch self {
        case .auto: return "auto"
        case .fromFont: return "from-font"
        case .under: return "under"
        case .left: return "left"
        case .right: return "right"
        }
    }
}

extension W3C.CSS.TextUnderlinePosition: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .fromFont:
            return "from-font"

        case .under:
            return "under"

        case .left:
            return "left"

        case .right:
            return "right"

        case .combined(let values):
            return W3C.CSS.Serialization.joined(values, separator: " ")

        case .global(let global):
            return global.description
        }
    }
}
