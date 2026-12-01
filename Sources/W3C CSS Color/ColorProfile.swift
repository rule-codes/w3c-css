public import W3C_CSS_Shared
public import W3C_CSS_Syntax
import W3C_CSS_Values

/// The `@color-profile` rule (CSS Color Level 5, section 12): a profile's name and its descriptors.
public struct ColorProfile: DescriptorRule {
    public var name: String
    public var descriptors: [Declaration] = []

    public init(_ name: String) {
        self.name = name
    }
}

extension ColorProfile {
    public static let identifier: String = "color-profile"

    public var prelude: String { W3C.CSSOM.Ident(name).description }

    public static let deviceCMYK = ColorProfile("device-cmyk")

    public func src(_ url: W3C.CSSOM.Url) -> ColorProfile {
        var profile = self
        profile = profile.setting("src", url.description)
        return profile
    }

    public func renderingIntent(_ intent: RenderingIntent) -> ColorProfile {
        var profile = self
        profile = profile.setting("rendering-intent", intent.rawValue)
        return profile
    }
}

extension ColorProfile {

    public enum RenderingIntent: String, Hashable, Sendable {

        case relativeColorimetric = "relative-colorimetric"

        case absoluteColorimetric = "absolute-colorimetric"

        case perceptual

        case saturation
    }
}
