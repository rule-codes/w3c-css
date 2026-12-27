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

    private func token(at position: Int) -> W3C.CSS.Token? {
        position >= 0 && position < tokens.count ? tokens[position] : nil
    }

    private func kind(at position: Int) -> W3C.CSS.Token.Kind? {
        position >= 0 && position < tokens.count ? tokens[position].kind : nil
    }

    func kind() -> W3C.CSS.Token.Kind? {
        index < limit ? kind(at: index) : nil
    }

    func kind(_ distance: UInt8) -> W3C.CSS.Token.Kind? {
        var position = index
        for _ in 0..<distance where position < limit { position += 1 }
        return position < limit ? kind(at: position) : nil
    }

    mutating func advance() {
        if index < limit { index += 1 }
    }

    var isAtEnd: Bool { index >= limit }

    func failure(_ reason: W3C.CSS.Selector.Error.Reason) -> W3C.CSS.Selector.Error {
        W3C.CSS.Selector.Error(reason, at: token(at: index)?.position ?? endPosition)
    }

    @discardableResult
    mutating func skipWhitespace() -> Bool {
        var skipped = false
        while kind() == .whitespace {
            advance()
            skipped = true
        }
        return skipped
    }

    mutating func take(_ wanted: W3C.CSS.Token.Kind) -> Bool {
        guard kind() == wanted else { return false }
        advance()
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
        var position = index
        while position < limit, let kind = kind(at: position) {
            switch kind {
            case .function, .leftParenthesis: expected.append(.rightParenthesis)
            case .leftBracket: expected.append(.rightBracket)
            case .leftBrace: expected.append(.rightBrace)

            default:
                if kind == expected.last {
                    _ = expected.popLast()
                } else if expected.isEmpty, kind == .rightParenthesis {
                    return position
                }
            }
            position += 1
        }
        return nil
    }

    func endOfItem(from start: Int) -> Int {
        var expected: [W3C.CSS.Token.Kind] = []
        var position = start
        while position < limit, let kind = kind(at: position) {
            switch kind {
            case .function, .leftParenthesis: expected.append(.rightParenthesis)
            case .leftBracket: expected.append(.rightBracket)
            case .leftBrace: expected.append(.rightBrace)

            case .comma where expected.isEmpty:
                return position

            default:
                if kind == expected.last { _ = expected.popLast() }
            }
            position += 1
        }
        return limit
    }

    func source(from start: Int, to end: Int) -> String {
        var first = start
        var last = end
        while first < last, kind(at: first) == .whitespace { first += 1 }
        while first < last, kind(at: last - 1) == .whitespace { last -= 1 }
        guard first < last, let head = token(at: first), let tail = token(at: last - 1) else { return "" }
        let lower = Swift.max(0, Int(bitPattern: head.position))
        let upper = Swift.max(0, Int(bitPattern: tail.end))
        return String(decoding: text.utf8.prefix(upper).dropFirst(lower), as: UTF8.self)
    }
}
