public import W3C_CSS_Shared
public import W3C_CSS_Values

public enum Padding: Property, LengthPercentageConvertible {

    case all(LengthPercentage)

    case verticalHorizontal(LengthPercentage, LengthPercentage)

    case topHorizontalBottom(LengthPercentage, LengthPercentage, LengthPercentage)

    case sides(LengthPercentage, LengthPercentage, LengthPercentage, LengthPercentage)

    case named(NamedSides)

    case global(Global)
}

extension Padding {
    public static let property: String = "padding"

    public static func lengthPercentage(_ value: LengthPercentage) -> Padding {
        .all(value)
    }
}

extension Padding {

    public var description: String {
        switch self {
        case .all(let value):
            return value.description

        case .verticalHorizontal(let vertical, let horizontal):
            return "\(vertical) \(horizontal)"

        case .topHorizontalBottom(let top, let horizontal, let bottom):
            return "\(top) \(horizontal) \(bottom)"

        case .sides(let top, let right, let bottom, let left):
            return "\(top) \(right) \(bottom) \(left)"

        case .named(let sides):

            // The shorthand sets every side; a side not given takes the initial value, zero.
            let top = sides.top ?? .px(0)
            let right = sides.right ?? .px(0)
            let bottom = sides.bottom ?? .px(0)
            let left = sides.left ?? .px(0)

            return if top == right && right == bottom && bottom == left {

                top.description
            } else if top == bottom && right == left {

                "\(top) \(right)"
            } else if right == left {

                "\(top) \(right) \(bottom)"
            } else {

                "\(top) \(right) \(bottom) \(left)"
            }

        case .global(let global):
            return global.description
        }
    }
}

extension Padding {

    public static func sides(vertical: LengthPercentage, horizontal: LengthPercentage) -> Padding {
        .verticalHorizontal(vertical, horizontal)
    }

    public static func sides(
        top: LengthPercentage? = nil,
        right: LengthPercentage? = nil,
        bottom: LengthPercentage? = nil,
        left: LengthPercentage? = nil
    ) -> Padding {
        .named(NamedSides(top: top, right: right, bottom: bottom, left: left))
    }

    public static func sides(
        vertical: LengthPercentage? = nil,
        horizontal: LengthPercentage? = nil
    ) -> Padding {
        .named(NamedSides(vertical: vertical, horizontal: horizontal))
    }

    public static let zero: Padding = .all(.px(0))
}

extension Padding: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .all(.px(Double(value)))
    }
}

extension Padding: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .all(.px(value))
    }
}
