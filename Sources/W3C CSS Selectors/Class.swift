public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct ClassSelector: Sendable, Hashable {

        private let className: String

        public init(_ className: String) {

            self.className = className.hasPrefix(".") ? String(className.dropFirst()) : className
        }
    }
}

extension W3C.CSS.ClassSelector: CustomStringConvertible {

    public var description: String {
        return "." + W3C.CSSOM.Ident(className).description
    }
}
