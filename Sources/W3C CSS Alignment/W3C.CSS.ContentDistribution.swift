public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum ContentDistribution: String, Sendable, Hashable, CaseIterable {

        case spaceBetween = "space-between"

        case spaceAround = "space-around"

        case spaceEvenly = "space-evenly"

        case stretch
    }
}

extension W3C.CSS.ContentDistribution: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
