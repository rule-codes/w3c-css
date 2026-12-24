public import W3C_CSS

extension W3C.CSS.Selector.Error {
    // UNFROZEN: later selector levels add ways to be wrong
    public enum Reason: Sendable, Hashable {
        case expectedSelector
        case expectedName
        case unexpectedToken
        case invalidAttribute
        case invalidNth
        case invalidArgument
        case missingArgument
        case misplacedPseudoElement
        case nestedHas
    }
}
