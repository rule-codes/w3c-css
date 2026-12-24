public import W3C_CSS

extension W3C.CSS.Selector {
    public init(parsing text: some StringProtocol) throws(Error) {
        var reader = Reader(text)
        self = try reader.whole { reader throws(Error) in try reader.complex() }
    }
}

extension W3C.CSS.Selector.List {
    public init(parsing text: some StringProtocol) throws(W3C.CSS.Selector.Error) {
        var reader = W3C.CSS.Selector.Reader(text)
        self = try reader.whole { reader throws(W3C.CSS.Selector.Error) in try reader.list() }
    }

    public init(forgiving text: some StringProtocol) {
        var reader = W3C.CSS.Selector.Reader(text)
        self = reader.forgivingList()
    }
}

extension W3C.CSS.Selector.Compound {
    public init(parsing text: some StringProtocol) throws(W3C.CSS.Selector.Error) {
        var reader = W3C.CSS.Selector.Reader(text)
        self = try reader.whole { reader throws(W3C.CSS.Selector.Error) in try reader.compound() }
    }
}

extension W3C.CSS.Selector.Simple {
    public init(parsing text: some StringProtocol) throws(W3C.CSS.Selector.Error) {
        let compound = try W3C.CSS.Selector.Compound(parsing: text)
        guard let only = compound.parts.first, compound.parts.count == 1 else {
            throw W3C.CSS.Selector.Error(.unexpectedToken, at: W3C.CSS.Selector.Reader(text).endPosition)
        }
        self = only
    }
}

extension W3C.CSS.Selector.Relative {
    public init(parsing text: some StringProtocol) throws(W3C.CSS.Selector.Error) {
        var reader = W3C.CSS.Selector.Reader(text)
        self = try reader.whole { reader throws(W3C.CSS.Selector.Error) in try reader.relative() }
    }
}

extension W3C.CSS.Selector.Nth {
    public init(parsing text: some StringProtocol) throws(W3C.CSS.Selector.Error) {
        var reader = W3C.CSS.Selector.Reader(text)
        self = try reader.whole { reader throws(W3C.CSS.Selector.Error) in try reader.nth() }
    }
}
