import Formatter
public import Geometry
import Numeric

extension Geometry.Path where Scalar == Double, Space == W3C.CSS.Space {
    public struct Context {
        let path: Geometry<Double, W3C.CSS.Space>.Path

        init(_ path: Geometry<Double, W3C.CSS.Space>.Path) {
            self.path = path
        }
    }
}

extension Geometry.Path.Context {
    // swift-linter:disable:next raw concept
    // REASON: CSS text for the clip-path property (a basic shape such as `circle(...)`), not a file path.
    public var clipPath: String {
        var d = ""

        for (subpathIndex, subpath) in path.subpaths.enumerated() {
            if subpathIndex == 0 {
                d += "M"
            } else {
                d += " M"
            }
            d +=
                " \(subpath.start.x.formatted(Formatter.Number())) \(subpath.start.y.formatted(Formatter.Number()))"

            for segment in subpath.segments {
                switch segment {
                case .line(let seg):
                    d += " L \(seg.end.x.formatted(Formatter.Number())) \(seg.end.y.formatted(Formatter.Number()))"

                case .bezier(let bez):

                    switch bez.controlPoints.count {
                    case 2:
                        if let end = bez.controlPoints.last {
                            d += " L \(end.x.formatted(Formatter.Number())) \(end.y.formatted(Formatter.Number()))"
                        }

                    case 3:
                        if bez.controlPoints.count >= 3 {
                            let cp = bez.controlPoints[1]
                            let end = bez.controlPoints[2]
                            d += " Q \(cp.x.formatted(Formatter.Number())) \(cp.y.formatted(Formatter.Number()))"
                            d += " \(end.x.formatted(Formatter.Number())) \(end.y.formatted(Formatter.Number()))"
                        }

                    case 4:
                        if bez.controlPoints.count >= 4 {
                            let cp1 = bez.controlPoints[1]
                            let cp2 = bez.controlPoints[2]
                            let end = bez.controlPoints[3]
                            d += " C \(cp1.x.formatted(Formatter.Number())) \(cp1.y.formatted(Formatter.Number()))"
                            d += " \(cp2.x.formatted(Formatter.Number())) \(cp2.y.formatted(Formatter.Number()))"
                            d += " \(end.x.formatted(Formatter.Number())) \(end.y.formatted(Formatter.Number()))"
                        }

                    default:

                        if let end = bez.controlPoints.last {
                            d += " L \(end.x.formatted(Formatter.Number())) \(end.y.formatted(Formatter.Number()))"
                        }
                    }

                case .arc(let arc):
                    let radius = arc.radius.formatted(Formatter.Number())
                    d += Self.arc(
                        radii: "\(radius) \(radius)",
                        rotation: 0,
                        sweep: arc.sweep.underlying,
                        mid: arc.point(at: 0.5),
                        end: arc.point(at: 1)
                    )

                case .ellipticalArc(let arc):
                    d += Self.arc(
                        radii: "\(arc.semiaxes.major.formatted(Formatter.Number())) \(arc.semiaxes.minor.formatted(Formatter.Number()))",
                        rotation: arc.rotation.underlying * 180 / Double.pi,
                        sweep: arc.sweep.underlying,
                        mid: arc.point(at: 0.5),
                        end: arc.point(at: 1)
                    )
                }
            }

            if subpath.isClosed {
                d += " Z"
            }
        }

        return "path(\(W3C.CSSOM.String(d)))"
    }

    /// SVG arc commands for an arc of the given sweep. A full turn starts and ends at one point,
    /// which one `A` command cannot draw, so it is written as two halves through its midpoint.
    private static func arc(
        radii: String,
        rotation: Double,
        sweep: Double,
        mid: Geometry<Double, W3C.CSS.Space>.Point<2>,
        end: Geometry<Double, W3C.CSS.Space>.Point<2>
    ) -> String {
        // WHY: Angles grow toward the positive y axis, which points down in CSS: SVG's sweep flag 1.
        let sweepFlag = sweep > 0 ? 1 : 0
        let head = " A \(radii) \(rotation.formatted(Formatter.Number()))"
        func point(_ point: Geometry<Double, W3C.CSS.Space>.Point<2>) -> String {
            "\(point.x.formatted(Formatter.Number())) \(point.y.formatted(Formatter.Number()))"
        }
        guard abs(sweep) < 2 * Double.pi else {
            return "\(head) 0 \(sweepFlag) \(point(mid))\(head) 0 \(sweepFlag) \(point(end))"
        }
        let largeArc = abs(sweep) > Double.pi ? 1 : 0
        return "\(head) \(largeArc) \(sweepFlag) \(point(end))"
    }
}
