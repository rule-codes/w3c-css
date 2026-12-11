public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum DisplayInside: String, Sendable, Hashable {

        case flow

        case flowRoot = "flow-root"

        case table

        case flex

        case grid

        case ruby
    }
}

extension W3C.CSS.DisplayInside: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
