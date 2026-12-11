public import W3C_CSS
import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder.Outset {
    @frozen public enum Value: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case number(W3C.CSS.Number)

        case length(W3C.CSS.Length)
    }
}

extension W3C.CSS.MaskBorder.Outset.Value {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .length(let length):
            return length.description
        }
    }
}
