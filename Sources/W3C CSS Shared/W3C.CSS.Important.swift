extension W3C.CSS {
    /// A property whose declaration carries `!important` (CSS Cascading Level 4, section 6.4).
    public struct Important<Base: Property>: Property {

        public let base: Base

        public init(_ base: Base) {
            self.base = base
        }
    }
}

extension W3C.CSS.Important {

    public static var property: String { Base.property }

    public var description: String { base.description }

    public var declaration: W3C.CSS.Declaration { base.declaration.important }

    public static func global(_ global: W3C.CSS.Global) -> Self {
        Self(Base.global(global))
    }
}

extension W3C.CSS.Property {
    /// The same value, declared `!important`.
    public var important: W3C.CSS.Important<Self> { W3C.CSS.Important(self) }
}
