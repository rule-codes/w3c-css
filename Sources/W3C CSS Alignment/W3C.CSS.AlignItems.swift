public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AlignItems: Property, SelfPositionConvertible, BaselinePositionConvertible {

        case normal

        case stretch

        case baseline(BaselinePosition)

        case position(OverflowPosition?, SelfPosition)

        case anchorCenter

        case global(Global)
    }
}

extension W3C.CSS.AlignItems {
    public static let property: String = "align-items"
}

extension W3C.CSS.AlignItems {

    public var description: String {
        switch self {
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

extension W3C.CSS.AlignItems {

    public static let baseline = Self.baseline(.baseline)

    public static let firstBaseline = Self.baseline(.firstBaseline)

    public static let lastBaseline = Self.baseline(.lastBaseline)

}
