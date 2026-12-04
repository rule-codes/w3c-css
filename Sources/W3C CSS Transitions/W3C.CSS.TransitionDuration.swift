public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum TransitionDuration: Property {

        case time(Time)

        case list([Time])

        case global(Global)

        public init(_ time: Time) {
            self = .time(time)
        }

        public init(_ times: [Time]) {
            self =
                if times.isEmpty {
                    .time(.zero)
                } else if times.count == 1 {
                    .time(times[0])
                } else {
                    .list(times)
                }
        }

        public init(_ times: Time...) {
            self.init(times)
        }
    }
}

extension W3C.CSS.TransitionDuration {
    public static let property: String = "transition-duration"

    public var description: String {
        switch self {
        case .time(let time):
            return time.description

        case .list(let times):
            return times.map { $0.description }.joined(separator: ", ")

        case .global(let global):
            return global.description
        }
    }

    public static func seconds(_ value: Double) -> W3C.CSS.TransitionDuration {
        .time(.s(value))
    }

    public static func milliseconds(_ value: Double) -> W3C.CSS.TransitionDuration {
        .time(.ms(value))
    }

    public static let zero = W3C.CSS.TransitionDuration(.zero)
}

extension W3C.CSS.TransitionDuration: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .time(W3C.CSS.Time(integerLiteral: value))
    }

    public init(floatLiteral value: Double) {
        self = .time(W3C.CSS.Time(floatLiteral: value))
    }
}
