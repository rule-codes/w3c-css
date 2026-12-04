extension W3C.CSS {
    public protocol Property: Sendable, Hashable, CustomStringConvertible, GlobalConvertible {

        static var property: String { get }

        var declaration: Declaration { get }
    }
}

extension W3C.CSS.Property {
    public var declaration: W3C.CSS.Declaration {
        .init(self)
    }
}

extension W3C.CSS.Declaration {
    public init<Propery: W3C.CSS.Property>(_ property: Propery) {
        self.init(name: .init(Propery.self), value: property.description)
    }
}
