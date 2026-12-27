import ASCII
import Testing

@Suite
struct `ASCII.Validation Tests` {
    @Test(arguments: [(UInt8(0x00), true), (UInt8(0x7F), true), (UInt8(0x80), false)])
    func `a byte is ASCII below 0x80`(byte: UInt8, expected: Bool) {
        #expect(ASCII.isASCII(byte) == expected)
        #expect(ASCII.Validation.isASCII(byte) == expected)
    }

    @Test(arguments: [0, 3, 8, 11, 16, 19])
    func `bytes are all ASCII until one is not, wherever it stands`(count: Int) {
        let bytes = [UInt8](repeating: 0x41, count: count)
        #expect(ASCII.isAllASCII(bytes))
        #expect(ASCII.Validation.isAllASCII(AnyCollection(bytes)))
        for index in bytes.indices {
            var other = bytes
            other[index] = 0x80
            #expect(!ASCII.isAllASCII(other))
            #expect(!ASCII.Validation.isAllASCII(AnyCollection(other)))
        }
    }

    @Test
    func `a buffer without memory is all ASCII`() {
        let buffer = unsafe UnsafeBufferPointer<UInt8>(start: nil, count: 0)
        #expect(unsafe ASCII.isAllASCII(buffer))
    }
}
