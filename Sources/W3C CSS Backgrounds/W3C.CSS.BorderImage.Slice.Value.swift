public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderImage.Slice {
    @frozen public enum Value: Sendable, Hashable, CustomStringConvertible {

        case number(W3C.CSS.Number)

        case percentage(W3C.CSS.Percentage)
    }
}

extension W3C.CSS.BorderImage.Slice.Value {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}
