import ASCII
import Byte
import Testing

@Suite
struct `ASCII Tests` {
    @Test
    func `whitespace is space, tab, line feed and carriage return`() {
        #expect(ASCII.whitespaces == [.sp, .htab, .lf, .cr])
    }

    @Test(arguments: [
        (ASCII.Line.Ending.lf, "a\nb\nc\nd"),
        (ASCII.Line.Ending.cr, "a\rb\rc\rd"),
        (ASCII.Line.Ending.crlf, "a\r\nb\r\nc\r\nd"),
    ])
    func `every line ending becomes the wanted one`(ending: ASCII.Line.Ending, expected: String) {
        let bytes = [Byte](utf8: "a\r\nb\rc\nd")
        #expect(ASCII.normalized(bytes, to: ending) == [Byte](utf8: expected))
    }

    @Test
    func `bytes without a line ending are unchanged`() {
        #expect(ASCII.normalized([Byte](utf8: "ab"), to: .crlf) == [Byte](utf8: "ab"))
    }

    @Test(arguments: [("\r", "\n"), ("\r\r", "\n\n"), ("\n\r", "\n\n"), ("\r\n\n", "\n\n"), ("", "")])
    func `line endings alone are normalized too`(text: String, expected: String) {
        #expect(ASCII.normalized([Byte](utf8: text), to: .lf) == [Byte](utf8: expected))
    }
}
