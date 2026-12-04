public import Cardinal
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct GridLine: Sendable, Hashable, CustomStringConvertible {
        private let type: LineType

        public init(_ number: some BinaryInteger) {
            self.type = .number(Int(number))
        }

        public init(_ name: String) {
            self.type = .name(name)
        }

        public init(span: Cardinal) {
            self.type = .span(Int(clamping: span))
        }

        public init(span name: String) {
            self.type = .spanName(name)
        }

        private init() {
            self.type = .auto
        }
    }
}

extension W3C.CSS.GridLine {

    private enum LineType: Sendable, Hashable {
        case number(Int)
        case name(String)
        case span(Int)
        case spanName(String)
        case auto
    }
}

extension W3C.CSS.GridLine {

    @available(*, deprecated, message: "rewrite: GridLine.init(span: Cardinal(UInt(clamping: $0)))")
    @_disfavoredOverload
    public init(span: some BinaryInteger) {
        self.type = .span(Int(span))
    }

    public static func end(_ number: some BinaryInteger) -> W3C.CSS.GridLine {

        let number = Int(number)
        let value = number > 0 ? -number : number
        return W3C.CSS.GridLine(value)
    }

    public static let auto = W3C.CSS.GridLine()

    public var description: String {
        switch type {
        case .number(let number):
            return number.description

        case .name(let name):
            return name

        case .span(let span):
            return "span \(span)"

        case .spanName(let name):
            return "span \(name)"

        case .auto:
            return "auto"
        }
    }
}
