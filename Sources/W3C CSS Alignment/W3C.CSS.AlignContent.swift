public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AlignContent: Property, BaselinePositionConvertible {

        case normal

        case baseline(BaselinePosition)

        case distribution(W3C.CSS.ContentDistribution)

        case position(OverflowPosition?, W3C.CSS.ContentPosition)

        case global(Global)
    }
}

extension W3C.CSS.AlignContent {
    public static let property: String = "align-content"
}

extension W3C.CSS.AlignContent {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .baseline(let position):
            return position.description

        case .distribution(let distribution):
            return distribution.description

        case .position(let overflow, let position):
            guard let overflow else {
                return position.description
            }
            return "\(overflow) \(position)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.AlignContent {

    public static let baseline = Self.baseline(.baseline)

    public static let firstBaseline = Self.baseline(.firstBaseline)

    public static let lastBaseline = Self.baseline(.lastBaseline)

    public static let spaceBetween = Self.distribution(.spaceBetween)

    public static let spaceAround = Self.distribution(.spaceAround)

    public static let spaceEvenly = Self.distribution(.spaceEvenly)

    public static let stretch = Self.distribution(.stretch)

    public static let center = Self.position(nil, .center)

    public static let start = Self.position(nil, .start)

    public static let end = Self.position(nil, .end)

    public static let flexStart = Self.position(nil, .flexStart)

    public static let flexEnd = Self.position(nil, .flexEnd)

    public static func safe(_ position: W3C.CSS.ContentPosition) -> Self {
        return .position(.safe, position)
    }

    public static func unsafe(_ position: W3C.CSS.ContentPosition) -> Self {
        return .position(.unsafe, position)
    }
}
