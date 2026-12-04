public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// The `@position-try` rule (CSS Anchor Positioning Level 1, section 5.1): a fallback's name and the
    /// declarations it tries, in the order set.
    public struct PositionTry: DescriptorRule {
        public var name: W3C.CSSOM.DashedIdent
        public var descriptors: [Declaration] = []

        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.name = name
        }
    }
}

extension W3C.CSS.PositionTry {
    public static let identifier: String = "position-try"

    public var prelude: String { name.description }

    public static func named(_ name: String) -> W3C.CSS.PositionTry {
        W3C.CSS.PositionTry(W3C.CSSOM.DashedIdent(name))
    }

    public func positionAnchor(_ value: String) -> W3C.CSS.PositionTry {
        setting("position-anchor", "\(value)")
    }

    public func positionArea(_ value: W3C.CSS.PositionArea) -> W3C.CSS.PositionTry {
        setting("position-area", "\(value)")
    }

    public func positionArea(_ value: PositionAreaValue) -> W3C.CSS.PositionTry {
        setting("position-area", "\(value.rawValue)")
    }

    public func top(_ value: AnchorValue) -> W3C.CSS.PositionTry {
        setting("top", "\(value.rawValue)")
    }

    public func right(_ value: AnchorValue) -> W3C.CSS.PositionTry {
        setting("right", "\(value.rawValue)")
    }

    public func bottom(_ value: AnchorValue) -> W3C.CSS.PositionTry {
        setting("bottom", "\(value.rawValue)")
    }

    public func left(_ value: AnchorValue) -> W3C.CSS.PositionTry {
        setting("left", "\(value.rawValue)")
    }

    public func inset(_ value: AnchorValue) -> W3C.CSS.PositionTry {
        setting("inset", "\(value.rawValue)")
    }

    public func width(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.PositionTry {
        setting("width", "\(value)")
    }

    public func height(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.PositionTry {
        setting("height", "\(value)")
    }

    public func margin(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.PositionTry {
        setting("margin", "\(value)")
    }

    public func margin(
        _ top: W3C.CSS.LengthPercentage,
        _ right: W3C.CSS.LengthPercentage,
        _ bottom: W3C.CSS.LengthPercentage,
        _ left: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.PositionTry {
        setting("margin", "\(top) \(right) \(bottom) \(left)")
    }

    public func alignSelf(_ value: SelfAlignment) -> W3C.CSS.PositionTry {
        setting("align-self", "\(value.rawValue)")
    }

    public func justifySelf(_ value: SelfAlignment) -> W3C.CSS.PositionTry {
        setting("justify-self", "\(value.rawValue)")
    }
}

extension W3C.CSS.PositionTry {

    public enum PositionAreaValue: String, Hashable, Sendable {

        case none
    }

    public enum AnchorValue: Hashable, Sendable {

        case anchor(String)

        case calc(String)
    }

    public enum SelfAlignment: String, Hashable, Sendable {

        case auto
        case normal
        case start
        case end
        case center
        case selfStart = "self-start"
        case selfEnd = "self-end"
        case flexStart = "flex-start"
        case flexEnd = "flex-end"

        case anchorCenter = "anchor-center"
    }
}

extension W3C.CSS.PositionTry.AnchorValue {

    public var rawValue: String {
        switch self {
        case .anchor(let edge):
            return "anchor(\(edge))"

        case .calc(let expression):
            return "calc(\(expression))"
        }
    }
}
