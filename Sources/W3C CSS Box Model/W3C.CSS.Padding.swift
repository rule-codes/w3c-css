public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum Padding: Property, LengthPercentageConvertible {

        case all(LengthPercentage)

        case verticalHorizontal(LengthPercentage, LengthPercentage)

        case topHorizontalBottom(LengthPercentage, LengthPercentage, LengthPercentage)

        case sides(LengthPercentage, LengthPercentage, LengthPercentage, LengthPercentage)

        case named(NamedSides)

        case global(Global)
    }
}

extension W3C.CSS.Padding {
    public static let property: String = "padding"

    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Padding {
        .all(value)
    }
}

extension W3C.CSS.Padding {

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

            // WHY: The shorthand sets every side; a side not given takes the initial value, zero.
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

extension W3C.CSS.Padding {

    public static func sides(vertical: W3C.CSS.LengthPercentage, horizontal: W3C.CSS.LengthPercentage) -> W3C.CSS.Padding {
        .verticalHorizontal(vertical, horizontal)
    }

    public static func sides(
        top: W3C.CSS.LengthPercentage? = nil,
        right: W3C.CSS.LengthPercentage? = nil,
        bottom: W3C.CSS.LengthPercentage? = nil,
        left: W3C.CSS.LengthPercentage? = nil
    ) -> W3C.CSS.Padding {
        .named(NamedSides(top: top, right: right, bottom: bottom, left: left))
    }

    public static func sides(
        vertical: W3C.CSS.LengthPercentage? = nil,
        horizontal: W3C.CSS.LengthPercentage? = nil
    ) -> W3C.CSS.Padding {
        .named(NamedSides(vertical: vertical, horizontal: horizontal))
    }

    public static let zero: W3C.CSS.Padding = .all(.px(0))
}

extension W3C.CSS.Padding: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .all(.px(Double(value)))
    }
}

extension W3C.CSS.Padding: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .all(.px(value))
    }
}
