public import W3C_CSS

extension W3C.CSS.Rule.Property {
    @frozen public enum Inheritance: Hashable {

        case inherited

        case notInherited
    }
}
