public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MinWidth: Property, LengthPercentageConvertible {
        case lengthPercentage(LengthPercentage)

        case auto

        case none

        case maxContent

        case minContent

        case fitContent(LengthPercentage? = nil)

        case stretch

        case global(Global)
    }
}

extension W3C.CSS.MinWidth {
    public static let property: String = "min-width"

    public static let fitContent: Self = .fitContent(nil)
}

extension W3C.CSS.MinWidth: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            lengthPercentage.description

        case .auto:
            "auto"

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

extension W3C.CSS.MinWidth: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}

/// A sizing or margin property accepts `anchor-size()` (CSS Anchor Positioning Level 1, section 4.1).
extension W3C.CSS.MinWidth: W3C.CSS.AnchorSizeConvertible {}
