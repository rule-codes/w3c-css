internal import W3C_CSS

extension W3C.CSS.Selector.Reader {
    mutating func nth() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Nth {
        switch kind() {
        case .ident(let word):
            let word = word.lowercased()
            if word == "odd" {
                advance()
                return .odd
            }
            if word == "even" {
                advance()
                return .even
            }
            if word.hasPrefix("-") { return try afterN(step: -1, unit: word.dropFirst()) }
            return try afterN(step: 1, unit: Substring(word))

        case .delim("+"):
            advance()
            guard case .ident(let word) = kind() else { throw failure(.invalidNth) }
            return try afterN(step: 1, unit: Substring(word.lowercased()))

        case .number(let number):
            guard number.isInteger, let offset = Int(number.representation) else { throw failure(.invalidNth) }
            advance()
            return .init(offset: offset)

        case .dimension(let number, let unit):
            guard number.isInteger, let step = Int(number.representation) else { throw failure(.invalidNth) }
            return try afterN(step: step, unit: Substring(unit.lowercased()))

        default:
            throw failure(.invalidNth)
        }
    }

    private mutating func afterN(step: Int, unit: Substring) throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Nth {
        guard unit.first == "n" else { throw failure(.invalidNth) }
        let rest = unit.dropFirst()
        if rest.isEmpty {
            advance()
            return .init(step: step, offset: try offsetAfterN())
        }
        guard rest.first == "-" else { throw failure(.invalidNth) }
        if rest.dropFirst().isEmpty {
            advance()
            skipWhitespace()
            return .init(step: step, offset: try signless(.minus))
        }
        guard let offset = Int(rest) else { throw failure(.invalidNth) }
        advance()
        return .init(step: step, offset: offset)
    }

    private mutating func offsetAfterN() throws(W3C.CSS.Selector.Error) -> Int {
        let start = index
        skipWhitespace()
        switch kind() {
        case .number(let number) where number.isSigned:
            guard number.isInteger, let offset = Int(number.representation) else { throw failure(.invalidNth) }
            advance()
            return offset

        case .delim("+"):
            advance()
            skipWhitespace()
            return try signless(.plus)

        case .delim("-"):
            advance()
            skipWhitespace()
            return try signless(.minus)

        default:
            index = start
            return 0
        }
    }

    private mutating func signless(_ sign: FloatingPointSign) throws(W3C.CSS.Selector.Error) -> Int {
        guard case .number(let number) = kind(), number.isInteger, !number.isSigned, let value = Int(number.representation), value >= 0 else {
            throw failure(.invalidNth)
        }
        advance()
        return sign == .minus ? -value : value
    }
}
