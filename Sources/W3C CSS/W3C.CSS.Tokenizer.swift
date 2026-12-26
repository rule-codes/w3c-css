internal import Text

extension W3C.CSS {
    public struct Tokenizer {
        private let text: String
        private var index: String.Index
        private var offset = 0

        private init(_ text: some StringProtocol) {
            self.text = String(text)
            self.index = self.text.startIndex
        }
    }
}

extension W3C.CSS.Tokenizer {
    public static func tokens(of text: some StringProtocol) -> [W3C.CSS.Token] {
        var tokenizer = Self(text)
        var tokens: [W3C.CSS.Token] = []
        tokens.reserveCapacity(tokenizer.text.utf8.count)
        while true {
            tokenizer.skipComments()
            let start = tokenizer.offset
            guard let kind = tokenizer.token() else { return tokens }
            tokens.append(
                W3C.CSS.Token(
                    kind,
                    position: Text.Position(_unchecked: Ordinal(UInt(start))),
                    end: Text.Position(_unchecked: Ordinal(UInt(tokenizer.offset)))
                )
            )
        }
    }
}

extension W3C.CSS.Tokenizer {
    private func peek(_ distance: Int = 0) -> Unicode.Scalar? {
        var target = index
        for _ in 0..<distance where target < text.endIndex {
            text.unicodeScalars.formIndex(after: &target)
        }
        return target < text.endIndex ? text.unicodeScalars[target] : nil
    }

    @discardableResult
    private mutating func advance() -> Unicode.Scalar {
        let scalar = text.unicodeScalars[index]
        text.unicodeScalars.formIndex(after: &index)
        offset += UTF8.width(scalar)
        return scalar
    }

    private static func isNewline(_ scalar: Unicode.Scalar) -> Bool {
        scalar == "\n" || scalar == "\r" || scalar == "\u{0C}"
    }

    private static func isWhitespace(_ scalar: Unicode.Scalar) -> Bool {
        isNewline(scalar) || scalar == " " || scalar == "\t"
    }

    private static func isDigit(_ scalar: Unicode.Scalar?) -> Bool {
        guard let scalar else { return false }
        return ("0"..."9").contains(scalar)
    }

    private static func isNameStart(_ scalar: Unicode.Scalar?) -> Bool {
        guard let scalar else { return false }
        return ("a"..."z").contains(scalar) || ("A"..."Z").contains(scalar)
            || scalar == "_" || scalar == "\0" || scalar.value >= 0x80
    }

    private static func isName(_ scalar: Unicode.Scalar?) -> Bool {
        isNameStart(scalar) || isDigit(scalar) || scalar == "-"
    }

    private func isEscape(_ distance: Int = 0) -> Bool {
        guard peek(distance) == "\\" else { return false }
        guard let next = peek(distance + 1) else { return true }
        return !Self.isNewline(next)
    }

    private func startsName() -> Bool {
        if peek() == "-" {
            return Self.isNameStart(peek(1)) || peek(1) == "-" || isEscape(1)
        }
        return Self.isNameStart(peek()) || isEscape()
    }

    private func startsNumber() -> Bool {
        var distance = 0
        if peek() == "+" || peek() == "-" { distance = 1 }
        if Self.isDigit(peek(distance)) { return true }
        return peek(distance) == "." && Self.isDigit(peek(distance + 1))
    }

    private mutating func skipComments() {
        while peek() == "/", peek(1) == "*" {
            advance()
            advance()
            while index < text.endIndex {
                if advance() == "*", peek() == "/" {
                    advance()
                    break
                }
            }
        }
    }

    private mutating func skipNewline() {
        if advance() == "\r", peek() == "\n" { advance() }
    }

    private mutating func escaped() -> Unicode.Scalar {
        guard index < text.endIndex else { return "\u{FFFD}" }
        guard text.unicodeScalars[index].properties.isASCIIHexDigit else {
            let scalar = advance()
            return scalar == "\0" ? "\u{FFFD}" : scalar
        }
        var value: UInt32 = 0
        var digits = 0
        while digits < 6, let next = peek(), next.properties.isASCIIHexDigit {
            value = value * 16 + UInt32(Character(advance()).hexDigitValue ?? 0)
            digits += 1
        }
        if let next = peek(), Self.isWhitespace(next) {
            if Self.isNewline(next) { skipNewline() } else { advance() }
        }
        guard value != 0, let scalar = Unicode.Scalar(value) else { return "\u{FFFD}" }
        return scalar
    }

    private mutating func name() -> String {
        var result = String.UnicodeScalarView()
        while true {
            if Self.isName(peek()) {
                let scalar = advance()
                result.append(scalar == "\0" ? "\u{FFFD}" : scalar)
            } else if isEscape() {
                advance()
                result.append(escaped())
            } else {
                return String(result)
            }
        }
    }

    private mutating func digits(into representation: inout String.UnicodeScalarView) {
        while Self.isDigit(peek()) {
            representation.append(advance())
        }
    }

    private mutating func numeric() -> W3C.CSS.Token.Kind {
        var representation = String.UnicodeScalarView()
        if peek() == "+" || peek() == "-" { representation.append(advance()) }
        digits(into: &representation)
        if peek() == ".", Self.isDigit(peek(1)) {
            representation.append(advance())
            digits(into: &representation)
        }
        if peek() == "e" || peek() == "E" {
            let signed = peek(1) == "+" || peek(1) == "-"
            if Self.isDigit(peek(signed ? 2 : 1)) {
                representation.append(advance())
                if signed { representation.append(advance()) }
                digits(into: &representation)
            }
        }
        let number = W3C.CSS.Token.Number(String(representation))
        if startsName() { return .dimension(number, unit: name()) }
        if peek() == "%" {
            advance()
            return .percentage(number)
        }
        return .number(number)
    }

    private mutating func string(until quote: Unicode.Scalar) -> W3C.CSS.Token.Kind {
        var result = String.UnicodeScalarView()
        while let next = peek() {
            if next == quote {
                advance()
                break
            }
            if Self.isNewline(next) { return .badString }
            advance()
            if next != "\\" {
                result.append(next == "\0" ? "\u{FFFD}" : next)
            } else if let following = peek() {
                if Self.isNewline(following) { skipNewline() } else { result.append(escaped()) }
            }
        }
        return .string(String(result))
    }

    private mutating func identLike() -> W3C.CSS.Token.Kind {
        let value = name()
        guard peek() == "(" else { return .ident(value) }
        advance()
        guard value.lowercased() == "url" else { return .function(value) }
        let argument = firstPastWhitespace()
        if argument == "\"" || argument == "'" { return .function(value) }
        return url()
    }

    private func firstPastWhitespace() -> Unicode.Scalar? {
        text.unicodeScalars[index...].first { !Self.isWhitespace($0) }
    }

    private mutating func url() -> W3C.CSS.Token.Kind {
        var result = String.UnicodeScalarView()
        skipWhitespace()
        while let next = peek() {
            if next == ")" {
                advance()
                break
            }
            if Self.isWhitespace(next) {
                skipWhitespace()
                if peek() == ")" || peek() == nil { continue }
                return badURL()
            }
            if next == "\"" || next == "'" || next == "(" || Self.isNonPrintable(next) { return badURL() }
            if next == "\\" {
                guard isEscape() else { return badURL() }
                advance()
                result.append(escaped())
            } else {
                advance()
                result.append(next == "\0" ? "\u{FFFD}" : next)
            }
        }
        return .url(String(result))
    }

    private static func isNonPrintable(_ scalar: Unicode.Scalar) -> Bool {
        let value = scalar.value
        return (0x01...0x08).contains(value) || value == 0x0B || (0x0E...0x1F).contains(value) || value == 0x7F
    }

    private mutating func badURL() -> W3C.CSS.Token.Kind {
        while index < text.endIndex {
            if isEscape() {
                advance()
                _ = escaped()
            } else if advance() == ")" {
                break
            }
        }
        return .badURL
    }

    private mutating func skipWhitespace() {
        while let next = peek(), Self.isWhitespace(next) {
            advance()
        }
    }

    private mutating func token() -> W3C.CSS.Token.Kind? {
        guard let next = peek() else { return nil }
        if Self.isWhitespace(next) {
            skipWhitespace()
            return .whitespace
        }
        if Self.isDigit(next) { return numeric() }
        if Self.isNameStart(next) { return identLike() }
        switch next {
        case "\"", "'":
            advance()
            return string(until: next)

        case "#":
            advance()
            guard Self.isName(peek()) || isEscape() else { return .delim(next) }
            let flag: W3C.CSS.Token.Hash = startsName() ? .id : .unrestricted
            return .hash(name(), flag)

        case "@":
            advance()
            return startsName() ? .atKeyword(name()) : .delim(next)

        case "+", ".":
            if startsNumber() { return numeric() }

        case "-":
            if startsNumber() { return numeric() }
            if peek(1) == "-", peek(2) == ">" {
                advance()
                advance()
                advance()
                return .commentCloser
            }
            if startsName() { return identLike() }

        case "<":
            if peek(1) == "!", peek(2) == "-", peek(3) == "-" {
                advance()
                advance()
                advance()
                advance()
                return .commentOpener
            }

        case "\\":
            if isEscape() { return identLike() }

        default:
            break
        }
        advance()
        return Self.punctuation(next) ?? .delim(next)
    }

    private static func punctuation(_ scalar: Unicode.Scalar) -> W3C.CSS.Token.Kind? {
        switch scalar {
        case ":": .colon
        case ";": .semicolon
        case ",": .comma
        case "[": .leftBracket
        case "]": .rightBracket
        case "(": .leftParenthesis
        case ")": .rightParenthesis
        case "{": .leftBrace
        case "}": .rightBrace
        default: nil
        }
    }
}

extension W3C.CSS.Tokenizer: Swift.Sendable {}
extension W3C.CSS.Tokenizer: Swift.Equatable {}
extension W3C.CSS.Tokenizer: Swift.Hashable {}
