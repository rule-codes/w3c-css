public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum JustifyContent: Property {

        case normal

        case distribution(W3C.CSS.ContentDistribution)

        case position(OverflowPosition?, W3C.CSS.ContentPosition)

        case left

        case right

        case global(Global)
    }
}

extension W3C.CSS.JustifyContent {
    public static let property: String = "justify-content"
}

extension W3C.CSS.JustifyContent: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .distribution(let distribution):
            return distribution.description

        case .position(let overflow, let position):
            guard let overflow else {
                return position.description
            }
            return "\(overflow) \(position)"

        case .left:
            return "left"

        case .right:
            return "right"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.JustifyContent {

    public static var spaceBetween: Self {
        return .distribution(.spaceBetween)
    }

    public static var spaceAround: Self {
        return .distribution(.spaceAround)
    }

    public static var spaceEvenly: Self {
        return .distribution(.spaceEvenly)
    }

    public static var stretch: Self {
        return .distribution(.stretch)
    }

    public static var center: Self {
        .center()
    }

    public static func center(
        overflowPosition: W3C.CSS.OverflowPosition? = nil
    ) -> Self {
        return .position(overflowPosition, .center)
    }

    public static var start: Self {
        .start()
    }

    public static func start(
        overflowPosition: W3C.CSS.OverflowPosition? = nil
    ) -> Self {
        return .position(overflowPosition, .start)
    }

    public static var end: Self {
        .end()
    }

    public static func end(
        overflowPosition: W3C.CSS.OverflowPosition? = nil
    ) -> Self {
        return .position(overflowPosition, .end)
    }

    public static func flexStart(
        overflowPosition: W3C.CSS.OverflowPosition? = nil
    ) -> Self {
        return .position(overflowPosition, .flexStart)
    }

    public static func flexEnd(
        overflowPosition: W3C.CSS.OverflowPosition? = nil
    ) -> Self {
        return .position(overflowPosition, .flexEnd)
    }

    public static func safe(
        _ position: W3C.CSS.ContentPosition
    ) -> Self {
        return .position(.safe, position)
    }

    public static func unsafe(
        _ position: W3C.CSS.ContentPosition
    ) -> Self {
        return .position(.unsafe, position)
    }
}
