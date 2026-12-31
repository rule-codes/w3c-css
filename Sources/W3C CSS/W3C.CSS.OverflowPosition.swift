extension W3C.CSS {
    @frozen public enum OverflowPosition: String, Hashable, CaseIterable {

        case safe

        case unsafe
    }
}

extension W3C.CSS.OverflowPosition: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
