import Testing
import W3C_CSSOM
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Time Tests` {
    @Test func `a time is written in its own unit`() {
        #expect(Time.s(1.5).description == "1.5s")
        #expect(Time.ms(200).description == "200ms")
        #expect(Time.zero.description == "0s")
        #expect(Time.oneSecond == .s(1))
        #expect(Time.halfSecond == .s(0.5))
    }

    @Test func `a literal time is in seconds`() {
        let whole: Time = 2
        let part: Time = 0.25
        #expect(whole == .s(2))
        #expect(part == .s(0.25))
    }

    @Test func `two literal times combine in the unit of the first`() {
        #expect(Time.s(1) + .s(0.5) == .s(1.5))
        #expect(Time.ms(300) - .ms(100) == .ms(200))
        #expect(Time.s(1) + .ms(500) == .s(1.5))
        #expect(Time.ms(500) + .s(1) == .ms(1500))
        #expect(Time.ms(200) * 2 == .ms(400))
        #expect(Time.s(1) / 4 == .s(0.25))
        #expect(-Time.s(1) == .s(-1))
    }

    @Test func `a time with a calculation combines into one more node`() {
        let variable = Time.substitution(.init("pace"))
        #expect(variable.description == "var(--pace)")
        #expect((variable + .ms(100)).description == "calc(var(--pace) + 100ms)")
        #expect((variable * 2).description == "calc(var(--pace) * 2)")
    }
}
