import Testing

@testable import W3C_CSS_Shared

@Suite
struct `Webkit Tests` {
    enum Sample: W3C.CSS.Property {
        case on
        case global(W3C.CSS.Global)

        static let property = "sample"

        var description: String {
            switch self {
            case .on: "on"
            case .global(let global): global.description
            }
        }
    }

    @Test
    func `the prefix goes before the property's name, the value stays`() {
        #expect(W3C.CSS.Webkit<Sample>.property == "-webkit-sample")
        #expect(W3C.CSS.Webkit(Sample.on).declaration.description == "-webkit-sample:on")
        #expect(W3C.CSS.Webkit<Sample>.inherit.description == "inherit")
    }
}
