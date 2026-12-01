public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

/// The `@position-try` rule (CSS Anchor Positioning Level 1, section 5.1): a fallback's name and the
/// declarations it tries, in the order set.
public struct PositionTry: DescriptorRule {
    public var name: W3C.CSSOM.DashedIdent
    public var descriptors: [Declaration] = []

    public init(_ name: W3C.CSSOM.DashedIdent) {
        self.name = name
    }
}

extension PositionTry {
    public static let identifier: String = "position-try"

    public var prelude: String { name.description }

    public static func named(_ name: String) -> PositionTry {
        PositionTry(W3C.CSSOM.DashedIdent(name))
    }

    public func positionAnchor(_ value: String) -> PositionTry {
        setting("position-anchor", "\(value)")
    }

    public func positionArea(_ value: PositionArea) -> PositionTry {
        setting("position-area", "\(value)")
    }

    public func positionArea(_ value: PositionAreaValue) -> PositionTry {
        setting("position-area", "\(value.rawValue)")
    }

    public func top(_ value: AnchorValue) -> PositionTry {
        setting("top", "\(value.rawValue)")
    }

    public func right(_ value: AnchorValue) -> PositionTry {
        setting("right", "\(value.rawValue)")
    }

    public func bottom(_ value: AnchorValue) -> PositionTry {
        setting("bottom", "\(value.rawValue)")
    }

    public func left(_ value: AnchorValue) -> PositionTry {
        setting("left", "\(value.rawValue)")
    }

    public func inset(_ value: AnchorValue) -> PositionTry {
        setting("inset", "\(value.rawValue)")
    }

    public func width(_ value: LengthPercentage) -> PositionTry {
        setting("width", "\(value)")
    }

    public func height(_ value: LengthPercentage) -> PositionTry {
        setting("height", "\(value)")
    }

    public func margin(_ value: LengthPercentage) -> PositionTry {
        setting("margin", "\(value)")
    }

    public func margin(
        _ top: LengthPercentage,
        _ right: LengthPercentage,
        _ bottom: LengthPercentage,
        _ left: LengthPercentage
    ) -> PositionTry {
        setting("margin", "\(top) \(right) \(bottom) \(left)")
    }

    public func alignSelf(_ value: SelfAlignment) -> PositionTry {
        setting("align-self", "\(value.rawValue)")
    }

    public func justifySelf(_ value: SelfAlignment) -> PositionTry {
        setting("justify-self", "\(value.rawValue)")
    }
}

extension PositionTry {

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

extension PositionTry.AnchorValue {

    public var rawValue: String {
        switch self {
        case .anchor(let edge):
            return "anchor(\(edge))"

        case .calc(let expression):
            return "calc(\(expression))"
        }
    }
}
