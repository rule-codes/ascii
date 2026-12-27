import ASCII
import Byte
import Testing

@Suite
struct `Swift.StringProtocol Tests` {
    @Test
    func `a string takes the wanted line ending`() {
        let text = "a\r\nb"
        #expect(text.normalized(to: .lf) == "a\nb")
        #expect(String.normalized(text, to: .cr) == "a\rb")
    }

    @Test(arguments: [
        (ASCII.Line.Ending.lf, "\n"),
        (ASCII.Line.Ending.cr, "\r"),
        (ASCII.Line.Ending.crlf, "\r\n"),
    ])
    func `a line ending has its text`(ending: ASCII.Line.Ending, expected: String) {
        #expect(String(ascii: ending) == expected)
    }

    @Test
    func `bytes and codes become text only when they are ASCII`() {
        let bytes: [Byte] = [ASCII.Code.h.byte, ASCII.Code.i.byte]
        let codes: [ASCII.Code] = [.h, .i]
        #expect(String(ascii: bytes) == "hi")
        #expect(String(ascii: [Byte(bitPattern: 0x80)]) == nil)
        #expect(String(ascii: codes) == "hi")
        #expect(String(ascii: ASCII.Code.h.byte) == "h")
        #expect(String(ascii: Byte(bitPattern: 0x80)) == nil)
    }

    @Test(arguments: [0, 1, 15, 16, 200])
    func `ASCII bytes of any length become the same text`(count: Int) {
        let text = String(repeating: "~", count: count)
        #expect(String(ascii: text.utf8.map(Byte.init(bitPattern:))) == text)
    }
}
