import ASCII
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

    @Test
    func `each code converts as its character does`() {
        for byte in UInt8(0)..<0x80 {
            let code = ASCII.Code(byte)
            let text = String(Unicode.Scalar(byte))
            #expect(String(ascii: [code.uppercased()]) == text.uppercased())
            #expect(String(ascii: [code.lowercased()]) == text.lowercased())
            #expect(ASCII.convert([code], to: .upper) == [code.uppercased()])
            #expect(ASCII.convert([code], to: .lower) == [code.lowercased()])
            #expect(ASCII.convert(text, to: .upper) == text.uppercased())
            #expect(ASCII.convert(text, to: .lower) == text.lowercased())
        }
    }
}
