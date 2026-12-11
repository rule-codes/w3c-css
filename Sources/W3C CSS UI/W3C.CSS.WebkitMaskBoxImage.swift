public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitMaskBoxImage: Property {

        case none

        case config(Source, EdgeOffset? = nil, RepeatStyle? = nil)

        case global(Global)
    }
}

extension W3C.CSS.WebkitMaskBoxImage {
    public static let property: String = "-webkit-mask-box-image"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .config(let source, let offset, let repeatStyle):
            var parts: [String] = [sourceDescription(source)]

            if let offset {
                parts.append(offsetDescription(offset))
            }

            if let repeatStyle {
                parts.append(repeatStyleDescription(repeatStyle))
            }

            return parts.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }

    private func sourceDescription(_ source: Source) -> String {
        switch source {
        case .url(let url):
            return url.description

        case .gradient(let gradient):

            return gradient.description
        }
    }

    private func offsetDescription(_ offset: EdgeOffset) -> String {
        var offsetValues: [String] = [offset.top.description]

        if let right = offset.right {
            offsetValues.append(right.description)

            if let bottom = offset.bottom {
                offsetValues.append(bottom.description)

                if let left = offset.left {
                    offsetValues.append(left.description)
                }
            }
        }

        return offsetValues.joined(separator: " ")
    }

    private func repeatStyleDescription(_ repeatStyle: RepeatStyle) -> String {
        guard let vertical = repeatStyle.vertical else {
            return repeatStyle.horizontal.rawValue
        }
        return "\(repeatStyle.horizontal.rawValue) \(vertical.rawValue)"
    }
}
