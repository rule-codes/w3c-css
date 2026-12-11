public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum DisplayOutside: String, Sendable, Hashable {

        case block

        case inline

        case runIn = "run-in"
    }
}

extension W3C.CSS.DisplayOutside: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
