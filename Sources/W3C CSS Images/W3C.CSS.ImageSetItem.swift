public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct ImageSetItem: Sendable, Hashable {
        public let url: W3C.CSSOM.Url
        public let resolution: String

        public init(url: W3C.CSSOM.Url, resolution: String) {
            self.url = url
            self.resolution = resolution
        }
    }
}
