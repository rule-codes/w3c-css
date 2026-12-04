import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Values

enum `FrequencyPercentage Tests` {}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - Frequency Values` {
        @Test(arguments: [
            (440, "Hz", "440Hz"),
            (2.5, "kHz", "2.5kHz"),
            (100, "Hz", "100Hz"),
            (1, "kHz", "1kHz"),
        ])
        func `frequency value renders correctly`(
            value: W3C.CSS.Number,
            unit: String,
            expected: String
        ) {
            let frequency: W3C.CSS.FrequencyPercentage
            frequency =
                if unit == "Hz" {
                    W3C.CSS.FrequencyPercentage.hz(value)
                } else {
                    W3C.CSS.FrequencyPercentage.khz(value)
                }
            #expect(frequency.description == expected)
        }

        @Test func `frequency case renders correctly`() {
            let customFreq = W3C.CSS.FrequencyPercentage.frequency(.hz(100))
            #expect(customFreq.description == "100Hz")
        }
    }
}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - Percentage Values` {
        @Test(arguments: [
            (75, "75%"),
            (100, "100%"),
            (0, "0%"),
            (33.3, "33.3%"),
            (50, "50%"),
        ])
        func `percentage value renders correctly`(
            value: W3C.CSS.Percentage,
            expected: String
        ) {
            let percentage = W3C.CSS.FrequencyPercentage.percentage(value)
            #expect(percentage.description == expected)
        }

        @Test func `percentage case renders correctly`() {
            let customPercentage = W3C.CSS.FrequencyPercentage.percentage(33.3)
            #expect(customPercentage.description == "33.3%")
        }
    }
}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - Integer and Double Constructors` {
        @Test func `hz factory with int equals hz factory with double`() {
            let intHz = W3C.CSS.FrequencyPercentage.hz(440)
            let doubleHz = W3C.CSS.FrequencyPercentage.hz(440.0)
            #expect(intHz == doubleHz)
        }

        @Test func `khz factory with int equals khz factory with double`() {
            let intKhz = W3C.CSS.FrequencyPercentage.khz(2)
            let doubleKhz = W3C.CSS.FrequencyPercentage.khz(2.0)
            #expect(intKhz == doubleKhz)
        }

        @Test func `percentage factory with int equals percentage factory with double`() {
            let intPercent = W3C.CSS.FrequencyPercentage.percentage(50)
            let doublePercent = W3C.CSS.FrequencyPercentage.percentage(50.0)
            #expect(intPercent == doublePercent)
        }
    }
}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - Hashable Conformance` {
        @Test func `equal frequency values are equal`() {
            let freq1 = W3C.CSS.FrequencyPercentage.hz(440)
            let freq2 = W3C.CSS.FrequencyPercentage.hz(440)
            #expect(freq1 == freq2)
        }

        @Test func `different frequency values are not equal`() {
            let freq1 = W3C.CSS.FrequencyPercentage.hz(440)
            let freq3 = W3C.CSS.FrequencyPercentage.hz(880)
            #expect(freq1 != freq3)
        }

        @Test func `equal percentage values are equal`() {
            let percent1 = W3C.CSS.FrequencyPercentage.percentage(75)
            let percent2 = W3C.CSS.FrequencyPercentage.percentage(75)
            #expect(percent1 == percent2)
        }

        @Test func `different percentage values are not equal`() {
            let percent1 = W3C.CSS.FrequencyPercentage.percentage(75)
            let percent3 = W3C.CSS.FrequencyPercentage.percentage(50)
            #expect(percent1 != percent3)
        }

        @Test func `frequency and percentage are not equal`() {
            let freq1 = W3C.CSS.FrequencyPercentage.hz(440)
            let percent1 = W3C.CSS.FrequencyPercentage.percentage(75)
            #expect(freq1 != percent1)
        }
    }
}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - Floating Point Rendering` {
        @Test func `floating point hz renders correctly`() {
            let floatHz = W3C.CSS.FrequencyPercentage.hz(440.5)
            #expect(floatHz.description == "440.5Hz")
        }

        @Test func `round hz truncates trailing zeros`() {
            let roundHz = W3C.CSS.FrequencyPercentage.hz(440.0)
            #expect(roundHz.description == "440Hz")
        }

        @Test func `floating point percentage renders correctly`() {
            let floatPercent = W3C.CSS.FrequencyPercentage.percentage(75.5)
            #expect(floatPercent.description == "75.5%")
        }

        @Test func `round percentage truncates trailing zeros`() {
            let roundPercent = W3C.CSS.FrequencyPercentage.percentage(75.0)
            #expect(roundPercent.description == "75%")
        }
    }
}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - CSS Property Usage` {
        @Test func `hz renders correctly in audio property`() {
            let audio = "pitch: \(W3C.CSS.FrequencyPercentage.hz(440))"
            #expect(audio == "pitch: 440Hz")
        }

        @Test func `khz renders correctly in audio property`() {
            let audio = "pitch: \(W3C.CSS.FrequencyPercentage.khz(2.5))"
            #expect(audio == "pitch: 2.5kHz")
        }

        @Test func `percentage renders correctly in audio property`() {
            let audio = "pitch: \(W3C.CSS.FrequencyPercentage.percentage(75))"
            #expect(audio == "pitch: 75%")
        }
    }
}

extension `FrequencyPercentage Tests` {
    @Suite
    struct `FrequencyPercentage - Edge Cases` {
        @Test func `zero values render correctly`() {
            #expect(W3C.CSS.FrequencyPercentage.hz(0).description == "0Hz")
            #expect(W3C.CSS.FrequencyPercentage.khz(0).description == "0kHz")
            #expect(W3C.CSS.FrequencyPercentage.percentage(0).description == "0%")
        }

        @Test func `negative values render correctly`() {
            #expect(W3C.CSS.FrequencyPercentage.hz(-440).description == "-440Hz")
            #expect(W3C.CSS.FrequencyPercentage.percentage(-25).description == "-25%")
        }

        @Test func `very small values preserve precision`() {
            #expect(W3C.CSS.FrequencyPercentage.hz(0.001).description == "0.001Hz")
            #expect(W3C.CSS.FrequencyPercentage.percentage(0.1).description == "0.1%")
        }

        @Test func `very large values render correctly`() {
            #expect(W3C.CSS.FrequencyPercentage.hz(999999).description == "999999Hz")
            #expect(W3C.CSS.FrequencyPercentage.khz(999).description == "999kHz")
        }

        @Test func `decimal precision is maintained`() {
            #expect(W3C.CSS.FrequencyPercentage.hz(440.123456).description == "440.123456Hz")
            #expect(W3C.CSS.FrequencyPercentage.percentage(33.333333).description == "33.333333%")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `FrequencyPercentage - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `frequency percentage creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.FrequencyPercentage.hz(W3C.CSS.Number(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `percentage creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.FrequencyPercentage.percentage(W3C.CSS.Percentage(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `frequency percentage comparison 100K times`() {
            let fp1 = W3C.CSS.FrequencyPercentage.hz(440)
            (0..<100_000).forEach { i in
                _ = W3C.CSS.FrequencyPercentage.hz(W3C.CSS.Number(i)) == fp1
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `factory method 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.FrequencyPercentage.khz(W3C.CSS.Number(i))
            }
        }
    }
}
