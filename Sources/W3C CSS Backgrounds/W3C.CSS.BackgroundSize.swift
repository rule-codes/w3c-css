public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundSize: Property {

        case contain

        case cover

        case auto

        case width(LengthPercentage)

        case size(LengthPercentage, LengthPercentage)

        case multiple([BackgroundSize])

        case global(Global)
    }
}

extension W3C.CSS.BackgroundSize {
    public static let property: String = "background-size"
}

extension W3C.CSS.BackgroundSize: CustomStringConvertible {

    public var description: String {
        switch self {
        case .contain:
            return "contain"

        case .cover:
            return "cover"

        case .auto:
            return "auto"

        case .width(let width):
            return width.description

        case .size(let width, let height):
            return "\(width) \(height)"

        case .multiple(let sizes):
            return W3C.CSS.Serialization.joined(sizes, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}
extension W3C.CSS.BackgroundSize: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.BackgroundSize {
        switch value {
        case .length(let length):
            return .width(.length(length))

        case .percentage(let percentage):
            return .width(.percentage(percentage))

        case .calculation(let calculation):
            return .width(.calculation(calculation))
        }
    }

}

extension W3C.CSS.BackgroundSize {

    public static let `default` = W3C.CSS.BackgroundSize.auto

    public static let autoSize = W3C.CSS.BackgroundSize.size(.auto, .auto)

    public static func values(_ sizes: [W3C.CSS.BackgroundSize]) -> W3C.CSS.BackgroundSize {
        if sizes.count == 1, case let size = sizes[0] {
            return size
        }
        return .multiple(sizes)
    }

    public static func values(_ sizes: W3C.CSS.BackgroundSize...) -> W3C.CSS.BackgroundSize {
        values(sizes)
    }
}
