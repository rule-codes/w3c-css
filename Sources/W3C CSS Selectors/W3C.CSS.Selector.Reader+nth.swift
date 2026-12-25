internal import W3C_CSS

extension W3C.CSS.Selector.Reader {
    mutating func nth() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Nth {
        switch kind() {
        case .ident(let word):
            let word = word.lowercased()
            if word == "odd" {
                index += 1
                return .odd
            }
            if word == "even" {
                index += 1
                return .even
            }
            if word.hasPrefix("-") { return try afterN(step: -1, unit: word.dropFirst()) }
            return try afterN(step: 1, unit: Substring(word))

        case .delim("+"):
            index += 1
            guard case .ident(let word) = kind() else { throw failure(.invalidNth) }
            return try afterN(step: 1, unit: Substring(word.lowercased()))

        case .number(let number):
            guard number.isInteger, let offset = Int(number.representation) else { throw failure(.invalidNth) }
            index += 1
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
            index += 1
            return .init(step: step, offset: try offsetAfterN())
        }
        guard rest.first == "-" else { throw failure(.invalidNth) }
        let digits = rest.dropFirst()
        if digits.isEmpty {
            index += 1
            skipWhitespace()
            return .init(step: step, offset: try signless(sign: -1))
        }
        guard digits.utf8.allSatisfy({ (UInt8(ascii: "0")...UInt8(ascii: "9")).contains($0) }), let offset = Int(digits) else {
            throw failure(.invalidNth)
        }
        index += 1
        return .init(step: step, offset: -offset)
    }

    private mutating func offsetAfterN() throws(W3C.CSS.Selector.Error) -> Int {
        let start = index
        skipWhitespace()
        switch kind() {
        case .number(let number) where number.isSigned:
            guard number.isInteger, let offset = Int(number.representation) else { throw failure(.invalidNth) }
            index += 1
            return offset

        case .delim("+"):
            index += 1
            skipWhitespace()
            return try signless(sign: 1)

        case .delim("-"):
            index += 1
            skipWhitespace()
            return try signless(sign: -1)

        default:
            index = start
            return 0
        }
    }

    private mutating func signless(sign: Int) throws(W3C.CSS.Selector.Error) -> Int {
        guard case .number(let number) = kind(), number.isInteger, !number.isSigned, let value = Int(number.representation) else {
            throw failure(.invalidNth)
        }
        index += 1
        return sign * value
    }
}
