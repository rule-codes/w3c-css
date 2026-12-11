public import W3C_CSS

extension W3C.CSS {
    @frozen public enum FeatureValue: Sendable, Hashable, CustomStringConvertible {

        case integer(Int)

        case on

        case off
    }
}
