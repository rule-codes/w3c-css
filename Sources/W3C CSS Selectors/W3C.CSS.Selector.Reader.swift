internal import Text
internal import W3C_CSS

extension W3C.CSS.Selector {
    struct Reader {
        let tokens: [W3C.CSS.Token]
        let text: String
        var index: Int
        var limit: Int
        var isNested = false
        var isInsideHas = false

        init(_ text: some StringProtocol) {
            self.text = String(text)
            self.tokens = W3C.CSS.Tokenizer.tokens(of: self.text)
            self.index = 0
            self.limit = tokens.count
        }
    }
}

extension W3C.CSS.Selector.Reader {
    var endPosition: Text.Position {
        Text.Position(_unchecked: Ordinal(UInt(text.utf8.count)))
    }

    func kind(_ distance: Int = 0) -> W3C.CSS.Token.Kind? {
        let target = index + distance
        return target < limit ? tokens[target].kind : nil
    }

    var isAtEnd: Bool { index >= limit }

    func failure(_ reason: W3C.CSS.Selector.Error.Reason) -> W3C.CSS.Selector.Error {
        W3C.CSS.Selector.Error(reason, at: index < tokens.count ? tokens[index].position : endPosition)
    }

    @discardableResult
    mutating func skipWhitespace() -> Bool {
        var skipped = false
        while kind() == .whitespace {
            index += 1
            skipped = true
        }
        return skipped
    }

    mutating func take(_ wanted: W3C.CSS.Token.Kind) -> Bool {
        guard kind() == wanted else { return false }
        index += 1
        return true
    }

    mutating func whole<Value>(_ read: (inout Self) throws(W3C.CSS.Selector.Error) -> Value) throws(W3C.CSS.Selector.Error) -> Value {
        skipWhitespace()
        let value = try read(&self)
        skipWhitespace()
        guard isAtEnd else { throw failure(.unexpectedToken) }
        return value
    }

    func closing() -> Int? {
        var expected: [W3C.CSS.Token.Kind] = []
        for position in index..<limit {
            let kind = tokens[position].kind
            switch kind {
            case .function, .leftParenthesis: expected.append(.rightParenthesis)
            case .leftBracket: expected.append(.rightBracket)
            case .leftBrace: expected.append(.rightBrace)

            default:
                if kind == expected.last {
                    expected.removeLast()
                } else if expected.isEmpty, kind == .rightParenthesis {
                    return position
                }
            }
        }
        return nil
    }

    func segments() -> [Range<Int>] {
        var ranges: [Range<Int>] = []
        var start = index
        var expected: [W3C.CSS.Token.Kind] = []
        for position in index..<limit {
            let kind = tokens[position].kind
            switch kind {
            case .function, .leftParenthesis: expected.append(.rightParenthesis)
            case .leftBracket: expected.append(.rightBracket)
            case .leftBrace: expected.append(.rightBrace)

            case .comma where expected.isEmpty:
                ranges.append(start..<position)
                start = position + 1

            default:
                if kind == expected.last { expected.removeLast() }
            }
        }
        ranges.append(start..<limit)
        return ranges
    }

    func source(from start: Int, to end: Int) -> String {
        var first = start
        var last = end
        while first < last, tokens[first].kind == .whitespace { first += 1 }
        while last > first, tokens[last - 1].kind == .whitespace { last -= 1 }
        guard first < last else { return "" }
        let lower = Int(bitPattern: tokens[first].position)
        let upper = Int(bitPattern: tokens[last - 1].end)
        return String(decoding: Array(text.utf8)[lower..<upper], as: UTF8.self)
    }
}
