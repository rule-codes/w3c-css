public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum Grid: Property {

        case none

        case template([GridTrackSize], [GridTrackSize])

        case autoFlow(AutoFlowDirection, AutoFlowDensity? = nil, GridTrackSize? = nil)

        case explicit([GridTrackSize], AutoFlow)

        case global(Global)
    }
}

extension W3C.CSS.Grid {
    public static let property: String = "grid"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .template(let rows, let columns):
            let rowsStr = rows.map { $0.description }.joined(separator: " ")
            let columnsStr = columns.map { $0.description }.joined(separator: " ")
            return "\(rowsStr) / \(columnsStr)"

        case .autoFlow(let direction, let density, let trackSize):
            // `auto-flow` stands on the side of the slash it flows along: rows left, columns right.
            let flow = density == .dense ? "auto-flow dense" : "auto-flow"
            let template = trackSize?.description ?? "auto"
            return switch direction {
            case .row: "\(flow) / \(template)"
            case .column: "\(template) / \(flow)"
            }

        case .explicit(let tracks, let autoFlow):
            let tracksStr = tracks.map { $0.description }.joined(separator: " ")
            return switch autoFlow.direction {
            case .row: "\(autoFlow) / \(tracksStr)"
            case .column: "\(tracksStr) / \(autoFlow)"
            }

        case .global(let value):
            return value.description
        }
    }
}

extension W3C.CSS.AutoFlow {

    public static func autoFlow(
        _ direction: W3C.CSS.AutoFlowDirection,
        _ density: W3C.CSS.AutoFlowDensity = .normal,
        _ trackSize: W3C.CSS.GridTrackSize? = nil
    ) -> W3C.CSS.AutoFlow {
        return W3C.CSS.AutoFlow(direction: direction, density: density, trackSize: trackSize)
    }

    public var description: String {
        var result = "auto-flow"
        if density == .dense {
            result += " dense"
        }
        if let size = trackSize {
            result += " \(size)"
        }
        return result
    }
}

extension W3C.CSS.GridTrackSize {
    public var description: String {
        return switch self {
        case .auto:
            "auto"

        case .fr(let value):
            value.formatted(Formatter.Number()) + "fr"

        case .minContent:
            "min-content"

        case .maxContent:
            "max-content"

        case .minMax(let min, let max):
            "minmax(\(min), \(max))"

        case .fitContent(let value):
            "fit-content(\(value))"

        case .lengthPercentage(let value):
            value.description

        case .repeat(let count, let tracks):
            "repeat(\(count), \(tracks.map(\.description).joined(separator: " ")))"
        }
    }
}
