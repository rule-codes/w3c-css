public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderImage.Width {
    public enum WidthValue: Sendable, Hashable, CustomStringConvertible,
        W3C.CSS.LengthPercentageConvertible
    {

        case auto

        case number(W3C.CSS.Number)

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }
}

extension W3C.CSS.BorderImage.Width.WidthValue {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .number(let number):
            return number.description

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description
        }
    }
}
