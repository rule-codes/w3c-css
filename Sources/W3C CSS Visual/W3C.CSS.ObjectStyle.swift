public import W3C_CSS
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public struct ObjectStyle: Sendable, Hashable {

        public let position: ObjectPosition

        public init(position: ObjectPosition) {
            self.position = position
        }
    }
}
