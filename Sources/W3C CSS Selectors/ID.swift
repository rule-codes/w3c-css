public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct IDSelector: Sendable, Hashable {

        private let id: String

        public init(_ id: String) {

            self.id = id.hasPrefix("#") ? String(id.dropFirst()) : id
        }
    }
}

extension W3C.CSS.IDSelector: CustomStringConvertible {

    public var description: String {
        return "#" + W3C.CSSOM.Ident(id).description
    }
}
