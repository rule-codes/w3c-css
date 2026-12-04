public import W3C_CSS_Shared

extension W3C.CSS {
    public struct GridLine: Sendable, Hashable, CustomStringConvertible {
        private let type: LineType

        public init(_ number: Int) {
            self.type = .number(number)
        }

        public init(_ name: String) {
            self.type = .name(name)
        }

        public init(span: Int) {
            self.type = .span(span)
        }

        public init(span name: String) {
            self.type = .spanName(name)
        }

        private init() {
            self.type = .auto
        }
    }
}
