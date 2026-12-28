import ASCII
import Byte
import Testing

@Suite
struct `ASCII.Hexadecimal Tests` {
    @Test
    func `a value and its digit convert both ways in each case`() {
        #expect(ASCII.Hexadecimal.code(9) == .`9`)
        #expect(ASCII.Hexadecimal.code(10) == .A)
        #expect(ASCII.Hexadecimal.code(15, case: .lower) == .f)
        #expect(ASCII.Hexadecimal.code(16) == nil)
        #expect(ASCII.Hexadecimal.value(.`7`) == 7)
        #expect(ASCII.Hexadecimal.value(.B) == 11)
        #expect(ASCII.Hexadecimal.value(.e) == 14)
        #expect(ASCII.Hexadecimal.value(.g) == nil)
    }

    @Test
    func `the sixteen values and their digits are each other's inverse`() {
        for value in UInt8(0)..<16 {
            let text = String(value, radix: 16)
            let lower = ASCII.Hexadecimal.code(value, case: .lower)
            let upper = ASCII.Hexadecimal.code(value, case: .upper)
            #expect(lower?.underlying == text.utf8.first)
            #expect(upper?.underlying == text.uppercased().utf8.first)
            #expect(lower.flatMap(ASCII.Hexadecimal.value) == value)
            #expect(upper.flatMap(ASCII.Hexadecimal.value) == value)
        }
        #expect(ASCII.Hexadecimal.code(.max) == nil)
    }

    @Test
    func `every byte is two digits, the high half first`() {
        for byte in UInt8.min ... .max {
            let digits = String(byte, radix: 16)
            let text = byte < 16 ? "0" + digits : digits
            let lower = ASCII.Hexadecimal.codes(byte, case: .lower)
            let upper = ASCII.Hexadecimal.codes(byte)
            #expect([lower.high.underlying, lower.low.underlying] == Array(text.utf8))
            #expect([upper.high.underlying, upper.low.underlying] == Array(text.uppercased().utf8))
        }
    }

    @Test
    func `a code has a value only when it is a digit`() {
        for byte in UInt8(0)..<0x80 {
            let expected = Character(Unicode.Scalar(byte)).hexDigitValue.map(UInt8.init)
            #expect(ASCII.Hexadecimal.value(ASCII.Code(byte)) == expected)
        }
    }

    @Test
    func `an octet is two digits, and only a digit has a value`() {
        for value in UInt8.min ... .max {
            let byte = Byte(bitPattern: value)
            let codes = ASCII.Hexadecimal.codes(byte)
            #expect(codes == ASCII.Hexadecimal.codes(value))
            #expect(ASCII.Hexadecimal.value(codes.high.byte) == value >> 4)
            #expect(ASCII.Hexadecimal.value(codes.low.byte) == value & 0x0F)
            let digit = value < 0x80 ? Character(Unicode.Scalar(value)).hexDigitValue.map(UInt8.init) : nil
            #expect(ASCII.Hexadecimal.value(byte) == digit)
        }
    }
}
