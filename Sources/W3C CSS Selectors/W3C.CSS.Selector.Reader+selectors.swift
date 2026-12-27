internal import W3C_CSS

extension W3C.CSS.Selector.Reader {
    mutating func list() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.List {
        var selectors: [W3C.CSS.Selector] = []
        repeat {
            skipWhitespace()
            selectors.append(try complex())
        } while take(.comma)
        return .init(selectors)
    }

    mutating func forgivingList() -> W3C.CSS.Selector.List {
        var selectors: [W3C.CSS.Selector] = []
        let outer = limit
        var start = index
        while true {
            let end = endOfItem(from: start)
            index = start
            limit = end
            do throws(W3C.CSS.Selector.Error) {
                selectors.append(try whole { reader throws(W3C.CSS.Selector.Error) in try reader.complex() })
            } catch {
            }
            limit = outer
            guard end < outer else { break }
            start = end + 1
        }
        index = outer
        return .init(selectors)
    }

    mutating func complex() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector {
        var selector = W3C.CSS.Selector(try compound())
        while true {
            let spaced = skipWhitespace()
            if let combinator = combinator() {
                skipWhitespace()
                selector.tail.append(.init(combinator, try compound()))
            } else if spaced, startsCompound() {
                selector.tail.append(.init(.descendant, try compound()))
            } else {
                return selector
            }
        }
    }

    mutating func relative() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Relative {
        let combinator = combinator()
        skipWhitespace()
        return .init(combinator, try complex())
    }

    mutating func combinator() -> W3C.CSS.Selector.Combinator? {
        switch kind() {
        case .delim(">"):
            advance()
            return .child

        case .delim("+"):
            advance()
            return .next

        case .delim("~"):
            advance()
            return .subsequent

        case .delim("|") where kind(1) == .delim("|"):
            advance()
            advance()
            return .column

        default:
            return nil
        }
    }

    func startsCompound() -> Bool {
        switch kind() {
        case .ident, .hash, .colon, .leftBracket: true
        case .delim(let scalar): scalar == "*" || scalar == "." || scalar == "&" || scalar == "|"
        default: false
        }
    }

    mutating func compound() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Compound {
        var parts: [W3C.CSS.Selector.Simple] = []
        var afterElement = false
        if let first = try typeOrUniversal() { parts.append(first) }
        while true {
            let start = index
            guard let part = try qualifier() else {
                guard !parts.isEmpty else { throw failure(.expectedSelector) }
                return .init(parts)
            }
            switch part {
            case .pseudoElement: afterElement = true
            case .pseudoClass: break

            default:
                if afterElement {
                    index = start
                    throw failure(.misplacedPseudoElement)
                }
            }
            parts.append(part)
        }
    }

    mutating func simple() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Simple {
        if let first = try typeOrUniversal() { return first }
        guard let part = try qualifier() else { throw failure(.expectedSelector) }
        return part
    }

    private mutating func qualifier() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Simple? {
        switch kind() {
        case .hash(let name, .id):
            advance()
            return .id(name)

        case .delim("."):
            advance()
            guard case .ident(let name) = kind() else { throw failure(.expectedName) }
            advance()
            return .class(name)

        case .delim("&"):
            advance()
            return .nesting

        case .leftBracket:
            return .attribute(try attribute())

        case .colon:
            return try pseudo()

        default:
            return nil
        }
    }

    mutating func typeOrUniversal() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Simple? {
        let namespace = namespace()
        switch kind() {
        case .ident(let name):
            advance()
            return .type(.init(name, namespace: namespace))

        case .delim("*"):
            advance()
            return namespace.map { .namespacedUniversal($0) } ?? .universal

        default:
            guard namespace == nil else { throw failure(.expectedName) }
            return nil
        }
    }

    mutating func namespace() -> W3C.CSS.Selector.Namespace? {
        func isSeparator(_ bar: W3C.CSS.Token.Kind?, before next: W3C.CSS.Token.Kind?) -> Bool {
            bar == .delim("|") && next != .delim("|") && next != .delim("=")
        }
        if isSeparator(kind(), before: kind(1)) {
            advance()
            return .absent
        }
        guard isSeparator(kind(1), before: kind(2)) else { return nil }
        switch kind() {
        case .ident(let prefix):
            advance()
            advance()
            return .prefix(prefix)

        case .delim("*"):
            advance()
            advance()
            return .any

        default:
            return nil
        }
    }

    mutating func attribute() throws(W3C.CSS.Selector.Error) -> W3C.CSS.AttributeSelector {
        advance()
        skipWhitespace()
        let namespace = namespace()
        guard case .ident(let name) = kind() else { throw failure(.invalidAttribute) }
        advance()
        skipWhitespace()
        if isAtEnd || take(.rightBracket) { return .init(attribute: name, namespace: namespace) }

        let match: W3C.CSS.AttributeSelector.Operator
        switch (kind(), kind(1)) {
        case (.delim("="), _): match = .equal
        case (.delim("~"), .delim("=")): match = .wordMatch
        case (.delim("|"), .delim("=")): match = .hyphenMatch
        case (.delim("^"), .delim("=")): match = .startsWith
        case (.delim("$"), .delim("=")): match = .endsWith
        case (.delim("*"), .delim("=")): match = .contains
        default: throw failure(.invalidAttribute)
        }
        advance()
        if match != .equal { advance() }
        skipWhitespace()

        let value: String
        switch kind() {
        case .ident(let text), .string(let text): value = text
        default: throw failure(.invalidAttribute)
        }
        advance()
        skipWhitespace()

        var modifier: W3C.CSS.AttributeSelector.Modifier?
        if case .ident(let flag) = kind() {
            guard let known = W3C.CSS.AttributeSelector.Modifier(rawValue: flag.lowercased()) else {
                throw failure(.invalidAttribute)
            }
            modifier = known
            advance()
            skipWhitespace()
        }
        guard isAtEnd || take(.rightBracket) else { throw failure(.invalidAttribute) }
        return .init(attribute: name, value: value, operator: match, modifier: modifier, namespace: namespace)
    }
}
