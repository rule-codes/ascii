import ASCII_Code
import Testing

@Suite
struct `ASCII.Case.Conversion Tests` {
    @Test
    func `codes convert to each case and keep what is not a letter`() {
        let codes: [ASCII.Code] = [.a, .Z, .`1`]
        #expect(ASCII.convert(codes, to: .upper) == [.A, .Z, .`1`])
        #expect(ASCII.convert(codes, to: .lower) == [.a, .z, .`1`])
    }

    @Test
    func `a string converts to each case and keeps non ASCII text`() {
        #expect(ASCII.convert("Ab-é", to: .upper) == "AB-é")
        #expect(ASCII.convert("Ab-é", to: .lower) == "ab-é")
        #expect(ASCII.convert("AB", to: .upper) == "AB")
        #expect(ASCII.convert("Ab"[...], to: .lower) == "ab")
    }
}
