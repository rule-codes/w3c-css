extension W3C.CSS.Token {
    // UNFROZEN: the token types of CSS Syntax; later levels add to them
    public enum Kind: Sendable, Hashable {
        case ident(String)
        case function(String)
        case atKeyword(String)
        case hash(String, Hash)
        case string(String)
        case badString
        case url(String)
        case badURL
        case delim(Unicode.Scalar)
        case number(Number)
        case percentage(Number)
        case dimension(Number, unit: String)
        case whitespace
        case commentOpener
        case commentCloser
        case colon
        case semicolon
        case comma
        case leftBracket
        case rightBracket
        case leftParenthesis
        case rightParenthesis
        case leftBrace
        case rightBrace
    }
}
