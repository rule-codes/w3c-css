internal import Text

extension W3C.CSS {
    public struct Tokenizer {
        private let text: String
        private var index: String.Index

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
            let start = tokenizer.position
            guard let kind = tokenizer.token() else { return tokens }
            tokens.append(
                W3C.CSS.Token(
                    kind,
                    position: start,
                    end: tokenizer.position
                )
            )
        }
    }
}

extension W3C.CSS.Tokenizer {
    private var position: Text.Position {
        let offset = text.utf8.distance(from: text.startIndex, to: index)
        return Text.Position(_unchecked: Ordinal(UInt(bitPattern: offset)))
    }

    private static func next(in text: String, after index: inout String.Index) -> Unicode.Scalar? {
        guard index < text.endIndex else { return nil }
        let scalar = text.unicodeScalars[index]
        index = text.unicodeScalars.index(after: index)
        return scalar
    }

    private func peek() -> Unicode.Scalar? {
        index < text.endIndex ? text.unicodeScalars[index] : nil
    }

    private func peek(_ distance: UInt8) -> Unicode.Scalar? {
        var target = index
        for _ in 0..<distance { _ = Self.next(in: text, after: &target) }
        return Self.next(in: text, after: &target)
    }

    @discardableResult
    private mutating func advance() -> Unicode.Scalar? {
        Self.next(in: text, after: &index)
    }

    private static func isNewline(_ scalar: Unicode.Scalar) -> Bool {
        scalar == "\n" || scalar == "\r" || scalar == "\u{0C}"
    }

    private static func isWhitespace(_ scalar: Unicode.Scalar) -> Bool {
        isNewline(scalar) || scalar == " " || scalar == "\t"
    }

    private static func isDigit(_ scalar: Unicode.Scalar?) -> Bool {
        guard let scalar else { return false }
        return scalar >= "0" && scalar <= "9"
    }

    private static func isNameStart(_ scalar: Unicode.Scalar?) -> Bool {
        guard let scalar else { return false }
        return scalar >= "a" && scalar <= "z" || scalar >= "A" && scalar <= "Z"
            || scalar == "_" || scalar == "\0" || scalar.value >= 0x80
    }

    private static func isName(_ scalar: Unicode.Scalar?) -> Bool {
        isNameStart(scalar) || isDigit(scalar) || scalar == "-"
    }

    private static func isEscape(_ scalar: Unicode.Scalar?, before next: @autoclosure () -> Unicode.Scalar?) -> Bool {
        guard scalar == "\\" else { return false }
        guard let next = next() else { return true }
        return !isNewline(next)
    }

    private func isEscape() -> Bool {
        Self.isEscape(peek(), before: peek(1))
    }

    private func startsName() -> Bool {
        if peek() == "-" {
            return Self.isNameStart(peek(1)) || peek(1) == "-" || Self.isEscape(peek(1), before: peek(2))
        }
        return Self.isNameStart(peek()) || isEscape()
    }

    private func startsNumber() -> Bool {
        let isSigned = peek() == "+" || peek() == "-"
        let first = isSigned ? peek(1) : peek()
        if Self.isDigit(first) { return true }
        return first == "." && Self.isDigit(isSigned ? peek(2) : peek(1))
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
        guard let first = peek() else { return "\u{FFFD}" }
        guard first.properties.isASCIIHexDigit else {
            advance()
            return first == "\0" ? "\u{FFFD}" : first
        }
        var digits = ""
        while digits.utf8.count < 6, let next = peek(), next.properties.isASCIIHexDigit {
            digits.unicodeScalars.append(next)
            advance()
        }
        if let next = peek(), Self.isWhitespace(next) {
            if Self.isNewline(next) { skipNewline() } else { advance() }
        }
        guard let value = UInt32(digits, radix: 16), value != 0, let scalar = Unicode.Scalar(value) else { return "\u{FFFD}" }
        return scalar
    }

    private mutating func name() -> String {
        var result = String.UnicodeScalarView()
        while true {
            if let next = peek(), Self.isName(next) {
                advance()
                result.append(next == "\0" ? "\u{FFFD}" : next)
            } else if isEscape() {
                advance()
                result.append(escaped())
            } else {
                return String(result)
            }
        }
    }

    private mutating func take(into representation: inout String.UnicodeScalarView) {
        if let scalar = advance() { representation.append(scalar) }
    }

    private mutating func digits(into representation: inout String.UnicodeScalarView) {
        while Self.isDigit(peek()) { take(into: &representation) }
    }

    private mutating func numeric() -> W3C.CSS.Token.Kind {
        var representation = String.UnicodeScalarView()
        if peek() == "+" || peek() == "-" { take(into: &representation) }
        digits(into: &representation)
        if peek() == ".", Self.isDigit(peek(1)) {
            take(into: &representation)
            digits(into: &representation)
        }
        if peek() == "e" || peek() == "E" {
            let signed = peek(1) == "+" || peek(1) == "-"
            if Self.isDigit(peek(signed ? 2 : 1)) {
                take(into: &representation)
                if signed { take(into: &representation) }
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
        var target = index
        while let scalar = Self.next(in: text, after: &target) {
            if !Self.isWhitespace(scalar) { return scalar }
        }
        return nil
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
