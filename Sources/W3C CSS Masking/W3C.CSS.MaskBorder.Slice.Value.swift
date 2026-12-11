public import W3C_CSS
import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder.Slice {
    @frozen public enum Value: Sendable, Hashable, CustomStringConvertible {

        case number(W3C.CSS.Number)

        case percentage(W3C.CSS.Percentage)
    }
}

extension W3C.CSS.MaskBorder.Slice.Value {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}
