public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum CalcKeyword: String, Sendable, Hashable {

        case e = "e"

        case pi = "pi"

        case infinity = "infinity"

        case negativeInfinity = "-infinity"

        case NaN = "NaN"
    }
}

extension W3C.CSS.CalcKeyword: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
