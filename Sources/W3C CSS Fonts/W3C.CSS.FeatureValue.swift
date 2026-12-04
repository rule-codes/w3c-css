public import W3C_CSS_Shared

extension W3C.CSS {
    public enum FeatureValue: Sendable, Hashable, CustomStringConvertible {

        case integer(Int)

        case on

        case off
    }
}
