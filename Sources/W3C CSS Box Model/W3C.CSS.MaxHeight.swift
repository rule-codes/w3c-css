public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaxHeight: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case none

        case maxContent

        case minContent

        case fitContent(LengthPercentage? = nil)

        case stretch

        case global(Global)
    }
}

extension W3C.CSS.MaxHeight {
    public static let property: String = "max-height"

    public static let fitContent: Self = .fitContent(nil)
}

extension W3C.CSS.MaxHeight: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            lengthPercentage.description

        case .none:
            "none"

        case .maxContent:
            "max-content"

        case .minContent:
            "min-content"

        case .fitContent(let lengthPercentage):
            if let description = lengthPercentage?.description {
                "fit-content(\(description))"
            } else {
                "fit-content"
            }

        case .stretch:
            "stretch"

        case .global(let global):
            global.description
        }
    }
}

extension W3C.CSS.MaxHeight: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}

extension W3C.CSS.MaxHeight: W3C.CSS.AnchorSizeConvertible {}
