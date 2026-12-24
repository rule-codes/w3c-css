internal import W3C_CSS

extension W3C.CSS.Selector.Reader {
    mutating func pseudo() throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Simple {
        let start = index
        index += 1
        let isElement = take(.colon)
        switch kind() {
        case .ident(let written):
            let name = Self.normalized(written)
            if isElement || ["before", "after", "first-line", "first-letter"].contains(name) {
                if isNested {
                    index = start
                    throw failure(.misplacedPseudoElement)
                }
                index += 1
                return .pseudoElement(.init(name))
            }
            guard !Self.needsArgument(name) else { throw failure(.missingArgument) }
            index += 1
            return .pseudoClass(.init(name))

        case .function(let written):
            let name = Self.normalized(written)
            if isElement, isNested {
                index = start
                throw failure(.misplacedPseudoElement)
            }
            if name == "has", !isElement, isInsideHas {
                index = start
                throw failure(.nestedHas)
            }
            index += 1
            let close = closing()
            let outer = (limit: limit, isNested: isNested, isInsideHas: isInsideHas)
            limit = close ?? limit
            let part: W3C.CSS.Selector.Simple =
                if isElement {
                    .pseudoElement(.init(name, try elementArgument(name, isClosed: close != nil)))
                } else {
                    .pseudoClass(.init(name, try classArgument(name, isClosed: close != nil)))
                }
            index = close.map { $0 + 1 } ?? limit
            (limit, isNested, isInsideHas) = outer
            return part

        default:
            throw failure(.expectedName)
        }
    }

    static func normalized(_ name: String) -> String {
        name.hasPrefix("--") ? name : name.lowercased()
    }

    static func needsArgument(_ name: String) -> Bool {
        switch name {
        case "is", "not", "where", "has", "lang", "dir", "state",
            "nth-child", "nth-last-child", "nth-of-type", "nth-last-of-type", "nth-col", "nth-last-col":
            true

        default:
            false
        }
    }

    mutating func classArgument(_ name: String, isClosed: Bool) throws(W3C.CSS.Selector.Error) -> W3C.CSS.Selector.Pseudo.Class.Argument {
        switch name {
        case "is", "where":
            isNested = true
            return .selectors(forgivingList())

        case "not":
            isNested = true
            return .selectors(try whole { reader throws(W3C.CSS.Selector.Error) in try reader.list() })

        case "has":
            isNested = true
            isInsideHas = true
            return .relative(try whole { reader throws(W3C.CSS.Selector.Error) in try reader.relativeList() })

        case "nth-child", "nth-last-child":
            skipWhitespace()
            let nth = try nth()
            let spaced = skipWhitespace()
            guard !isAtEnd else { return .nth(nth) }
            guard spaced, case .ident(let word) = kind(), word.lowercased() == "of" else { throw failure(.invalidNth) }
            index += 1
            isNested = true
            return .nth(nth, of: try whole { reader throws(W3C.CSS.Selector.Error) in try reader.list() })

        case "nth-of-type", "nth-last-of-type", "nth-col", "nth-last-col":
            return .nth(try whole { reader throws(W3C.CSS.Selector.Error) in try reader.nth() })

        case "host", "host-context":
            isNested = true
            let compound = try whole { reader throws(W3C.CSS.Selector.Error) in try reader.compound() }
            return .selectors([.init(compound)])

        case "lang":
            var ranges: [String] = []
            repeat {
                skipWhitespace()
                switch kind() {
                case .ident(let range), .string(let range): ranges.append(range)
                default: throw failure(.invalidArgument)
                }
                index += 1
                skipWhitespace()
            } while take(.comma)
            guard isAtEnd else { throw failure(.invalidArgument) }
            return .identifiers(ranges)

        case "dir", "state":
            return .identifier(try whole { reader throws(W3C.CSS.Selector.Error) in try reader.identifier() })

        default:
            return .value(try anyValue(isClosed: isClosed))
        }
    }

    mutating func relativeList() throws(W3C.CSS.Selector.Error) -> [W3C.CSS.Selector.Relative] {
        var relatives: [W3C.CSS.Selector.Relative] = []
        repeat {
            skipWhitespace()
            relatives.append(try relative())
            skipWhitespace()
        } while take(.comma)
        return relatives
    }

    mutating func identifier() throws(W3C.CSS.Selector.Error) -> String {
        guard case .ident(let name) = kind() else { throw failure(.invalidArgument) }
        index += 1
        return name
    }

    mutating func elementArgument(_ name: String, isClosed: Bool) throws(W3C.CSS.Selector.Error) -> String {
        switch name {
        case "slotted":
            isNested = true
            return try whole { reader throws(W3C.CSS.Selector.Error) in try reader.compound() }.description

        case "cue", "cue-region":
            isNested = true
            return try whole { reader throws(W3C.CSS.Selector.Error) in try reader.list() }.description

        case "part":
            var names: [String] = []
            repeat {
                skipWhitespace()
                names.append(W3C.CSSOM.Ident(try identifier()).description)
                skipWhitespace()
            } while !isAtEnd
            return W3C.CSS.Serialization.joined(names, separator: " ")

        case "highlight":
            return W3C.CSSOM.Ident(try whole { reader throws(W3C.CSS.Selector.Error) in try reader.identifier() }).description

        default:
            return try anyValue(isClosed: isClosed)
        }
    }

    mutating func anyValue(isClosed: Bool) throws(W3C.CSS.Selector.Error) -> String {
        guard isClosed else { throw failure(.invalidArgument) }
        var expected: [W3C.CSS.Token.Kind] = []
        let start = index
        while let next = kind() {
            switch next {
            case .badString, .badURL: throw failure(.invalidArgument)
            case .function, .leftParenthesis: expected.append(.rightParenthesis)
            case .leftBracket: expected.append(.rightBracket)
            case .leftBrace: expected.append(.rightBrace)

            case .rightParenthesis, .rightBracket, .rightBrace:
                guard expected.popLast() == next else { throw failure(.invalidArgument) }

            default: break
            }
            index += 1
        }
        let value = source(from: start, to: limit)
        guard expected.isEmpty, !value.isEmpty else { throw failure(.invalidArgument) }
        return value
    }
}
