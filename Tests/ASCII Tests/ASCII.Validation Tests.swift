import ASCII
import Byte
import Testing

@Suite
struct `ASCII.Validation Tests` {
    @Test(arguments: [(UInt8(0x00), true), (UInt8(0x7F), true), (UInt8(0x80), false)])
    func `a byte is ASCII below 0x80`(octet: UInt8, expected: Bool) {
        let byte = Byte(bitPattern: octet)
        #expect(ASCII.isASCII(byte) == expected)
        #expect(ASCII.Validation.isASCII(byte) == expected)
    }

    @Test(arguments: [0, 3, 8, 11, 16, 19])
    func `bytes are all ASCII until one is not, wherever it stands`(count: Int) {
        let bytes = [Byte](repeating: ASCII.Code.A.byte, count: count)
        #expect(ASCII.isAllASCII(bytes))
        #expect(ASCII.Validation.isAllASCII(AnyCollection(bytes)))
        for index in bytes.indices {
            var other = bytes
            other[index] = Byte(bitPattern: 0x80)
            #expect(!ASCII.isAllASCII(other))
            #expect(!ASCII.Validation.isAllASCII(AnyCollection(other)))
        }
    }

    @Test
    func `a buffer without memory is all ASCII`() {
        let buffer = unsafe UnsafeBufferPointer<Byte>(start: nil, count: 0)
        #expect(unsafe ASCII.isAllASCII(buffer))
    }
}
