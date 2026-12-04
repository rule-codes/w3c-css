public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitMaskBoxImage.EdgeOffset {
    public enum OffsetValue: Sendable, Hashable, CustomStringConvertible {

        case number(Int)

        case length(W3C.CSS.Length)

        case percentage(W3C.CSS.Percentage)
    }
}

extension W3C.CSS.WebkitMaskBoxImage.EdgeOffset.OffsetValue {
    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .length(let length):
            return length.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}
