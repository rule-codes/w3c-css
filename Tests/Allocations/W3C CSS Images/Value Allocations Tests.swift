#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Images
    import W3C_CSS_Values

    private enum Sample {
        static let url: W3C.CSSOM.Url = "a.svg"
        static let colors: [W3C.CSS.Color] = [.currentColor, .transparent]
        static let items: [(url: W3C.CSSOM.Url, resolution: String)] = [(url: Sample.url, resolution: "1x")]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Gradient is counted by hand`() {
            Self.record("W3C.CSS.Gradient.conicGradient(from:at:colors:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Gradient.conicGradient(from: .deg(1), at: .keyword(.center), colors: Sample.colors))
            }
        }

        @Test
        func `W3C.CSS.Image is counted by hand`() {
            Self.record("W3C.CSS.Image.imageSet(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Image.imageSet(Sample.items)) }
        }

        @Test
        func `W3C.CSS.ImageResolution is counted by hand`() {
            Self.record("W3C.CSS.ImageResolution.fromImage", expected: 0) { Benchmark.consume(W3C.CSS.ImageResolution.fromImage as W3C.CSS.ImageResolution) }
        }

        @Test
        func `W3C.CSS.ImageSetItem is counted by hand`() {
            Self.record("W3C.CSS.ImageSetItem.init(url:resolution:)", expected: 0) { Benchmark.consume(W3C.CSS.ImageSetItem(url: Sample.url, resolution: "1x")) }
        }

        @Test
        func `W3C.CSS.Marker is counted by hand`() {
            Self.record("W3C.CSS.Marker.externalReference(file:id:)", expected: 0) { Benchmark.consume(W3C.CSS.Marker.externalReference(file: Sample.url, id: "a")) }
        }

        @Test
        func `W3C.CSS.MarkerEnd is counted by hand`() {
            Self.record("W3C.CSS.MarkerEnd.externalReference(file:id:)", expected: 0) { Benchmark.consume(W3C.CSS.MarkerEnd.externalReference(file: Sample.url, id: "a")) }
        }

        @Test
        func `W3C.CSS.MarkerMid is counted by hand`() {
            Self.record("W3C.CSS.MarkerMid.externalReference(file:id:)", expected: 0) { Benchmark.consume(W3C.CSS.MarkerMid.externalReference(file: Sample.url, id: "a")) }
        }

        @Test
        func `W3C.CSS.MarkerStart is counted by hand`() {
            Self.record("W3C.CSS.MarkerStart.externalReference(file:id:)", expected: 0) { Benchmark.consume(W3C.CSS.MarkerStart.externalReference(file: Sample.url, id: "a")) }
        }
    }
#endif
