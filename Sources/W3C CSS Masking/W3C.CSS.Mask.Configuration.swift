public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let reference: Reference

        public let position: Position?

        public let size: Size?

        public let `repeat`: RepeatStyle?

        public let clip: GeometryBox?

        public let origin: GeometryBox?

        public let composite: Composite?

        public let mode: MaskingMode?

        public init(
            _ reference: Reference,
            position: Position? = nil,
            size: Size? = nil,
            repeat: RepeatStyle? = nil,
            clip: GeometryBox? = nil,
            origin: GeometryBox? = nil,
            composite: Composite? = nil,
            mode: MaskingMode? = nil
        ) {
            self.reference = reference
            self.position = position
            self.size = size
            self.repeat = `repeat`
            self.clip = clip
            self.origin = origin
            self.composite = composite
            self.mode = mode
        }
    }
}

extension W3C.CSS.Mask.Configuration {

    public var description: String {
        var parts: [String] = []

        parts.append(reference.description)

        if let mode {
            parts.append(modeDescription(mode))
        }

        if let position {
            let positionPart = positionDescription(position)

            if let size {
                parts.append("\(positionPart) / \(sizeDescription(size))")
            } else {
                parts.append(positionPart)
            }
        } else if let size {
            parts.append("0% 0% / \(sizeDescription(size))")
        }

        if let `repeat` {
            parts.append(repeatDescription(`repeat`))
        }

        if let origin {
            if let clip {

                if clip != origin {
                    parts.append(geometryBoxDescription(origin))
                    parts.append(clipDescription(clip))
                } else {

                    parts.append(geometryBoxDescription(origin))
                }
            } else {
                parts.append(geometryBoxDescription(origin))
            }
        } else if let clip {
            parts.append(clipDescription(clip))
        }

        if let composite {
            parts.append(compositeDescription(composite))
        }

        return parts.joined(separator: " ")
    }

    private func positionDescription(_ position: W3C.CSS.Mask.Position) -> String {
        switch position {
        case .keywords(let horizontal, let vertical):
            return "\(horizontal.rawValue) \(vertical.rawValue)"

        case .custom(let x, let y):
            return "\(x) \(y)"

        case .center:
            return "center"

        case .top:
            return "top"

        case .bottom:
            return "bottom"

        case .left:
            return "left"

        case .right:
            return "right"
        }
    }

    private func sizeDescription(_ size: W3C.CSS.Mask.Size) -> String {
        switch size {
        case .dimensions(let width, let height):
            return "\(width) \(height)"

        case .cover:
            return "cover"

        case .contain:
            return "contain"

        case .auto:
            return "auto"
        }
    }

    private func repeatDescription(_ repeat: W3C.CSS.Mask.RepeatStyle) -> String {
        switch `repeat` {
        case .repeatX:
            return "repeat-x"

        case .repeatY:
            return "repeat-y"

        case .repeat:
            return "repeat"

        case .space:
            return "space"

        case .round:
            return "round"

        case .noRepeat:
            return "no-repeat"

        case .horizontalVertical(let horizontal, let vertical):
            return "\(horizontal.rawValue) \(vertical.rawValue)"
        }
    }

    private func geometryBoxDescription(_ box: W3C.CSS.Mask.GeometryBox) -> String {
        switch box {
        case .contentBox:
            return "content-box"

        case .paddingBox:
            return "padding-box"

        case .borderBox:
            return "border-box"

        case .marginBox:
            return "margin-box"

        case .fillBox:
            return "fill-box"

        case .strokeBox:
            return "stroke-box"

        case .viewBox:
            return "view-box"

        case .noClip:
            return "no-clip"
        }
    }

    private func clipDescription(_ clip: W3C.CSS.Mask.GeometryBox) -> String {
        guard clip == .noClip else {
            return geometryBoxDescription(clip)
        }
        return "no-clip"
    }

    private func compositeDescription(_ composite: W3C.CSS.Mask.Composite) -> String {
        switch composite {
        case .add:
            return "add"

        case .subtract:
            return "subtract"

        case .intersect:
            return "intersect"

        case .exclude:
            return "exclude"
        }
    }

    private func modeDescription(_ mode: W3C.CSS.Mask.MaskingMode) -> String {
        switch mode {
        case .alpha:
            return "alpha"

        case .luminance:
            return "luminance"

        case .matchSource:
            return "match-source"
        }
    }
}
