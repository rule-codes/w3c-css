public import W3C_CSS

extension W3C.CSS.ObjectFit {
    @frozen public enum Keyword: Sendable, Hashable, CustomStringConvertible {

        case contain

        case cover

        case fill

        case none

        case scaleDown
    }
}
