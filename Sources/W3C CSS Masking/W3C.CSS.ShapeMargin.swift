public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ShapeMargin: Property, LengthPercentageConvertible, CustomStringConvertible {
        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.ShapeMargin {
    public static let property: String = "shape-margin"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}
