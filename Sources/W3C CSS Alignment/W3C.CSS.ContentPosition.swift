public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum ContentPosition: String, Sendable, Hashable, CaseIterable {

        case center

        case start

        case end

        case flexStart = "flex-start"

        case flexEnd = "flex-end"

        case left

        case right
    }
}

extension W3C.CSS.ContentPosition: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
