public import W3C_CSS

extension W3C.CSS {
    @frozen public enum Position: Sendable, Hashable {

        case keyword(Keyword)

        case value(LengthPercentage)

        case keywords(Keyword, Keyword)

        case keywordValue(Keyword, LengthPercentage)

        case valueKeyword(LengthPercentage, Keyword)

        case values(LengthPercentage, LengthPercentage)

        case offsets(Keyword, LengthPercentage, Keyword, LengthPercentage)
    }
}

extension W3C.CSS.Position {

    public static let center: W3C.CSS.Position = .keyword(.center)

    public static let top: W3C.CSS.Position = .keyword(.top)

    public static let right: W3C.CSS.Position = .keyword(.right)

    public static let bottom: W3C.CSS.Position = .keyword(.bottom)

    public static let left: W3C.CSS.Position = .keyword(.left)

    public static let topLeft: W3C.CSS.Position = .keywords(.top, .left)

    public static let topRight: W3C.CSS.Position = .keywords(.top, .right)

    public static let bottomLeft: W3C.CSS.Position = .keywords(.bottom, .left)

    public static let bottomRight: W3C.CSS.Position = .keywords(.bottom, .right)

}

extension W3C.CSS.Position: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Position {
        .value(value)
    }
}

extension W3C.CSS.Position: CustomStringConvertible {

    public var description: String {
        switch self {
        case .keyword(let keyword):
            return keyword.rawValue

        case .value(let value):
            return value.description

        case .keywords(let keyword1, let keyword2):
            return W3C.CSS.Serialization.joined([keyword1, keyword2], separator: " ") { keyword in keyword.rawValue }

        case .keywordValue(let keyword, let value):
            return "\(keyword.rawValue) \(value)"

        case .valueKeyword(let value, let keyword):
            return "\(value) \(keyword.rawValue)"

        case .values(let value1, let value2):
            return "\(value1) \(value2)"

        case .offsets(let keyword1, let offset1, let keyword2, let offset2):
            let keywords = [keyword1, keyword2].map { keyword in keyword.rawValue }
            return "\(keywords[0]) \(offset1) \(keywords[1]) \(offset2)"
        }
    }
}
