public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AlignSelf: Property, SelfPositionConvertible, BaselinePositionConvertible {

        case auto

        case normal

        case stretch

        case baseline(BaselinePosition)

        case position(OverflowPosition?, SelfPosition)

        case anchorCenter

        case global(Global)
    }
}

extension W3C.CSS.AlignSelf {
    public static let property: String = "align-self"
}

extension W3C.CSS.AlignSelf {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .normal:
            return "normal"

        case .stretch:
            return "stretch"

        case .baseline(let position):
            return position.description

        case .position(let overflow, let position):
            guard let overflow else {
                return position.description
            }
            return "\(overflow) \(position)"

        case .anchorCenter:
            return "anchor-center"

        case .global(let global):
            return global.description
        }
    }
}
