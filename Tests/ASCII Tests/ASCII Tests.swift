import ASCII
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
        let bytes = Array("a\r\nb\rc\nd".utf8)
        #expect(ASCII.normalized(bytes, to: ending) == Array(expected.utf8))
    }

    @Test
    func `bytes without a line ending are unchanged`() {
        #expect(ASCII.normalized(Array("ab".utf8), to: .crlf) == Array("ab".utf8))
    }

    @Test(arguments: [("\r", "\n"), ("\r\r", "\n\n"), ("\n\r", "\n\n"), ("\r\n\n", "\n\n"), ("", "")])
    func `line endings alone are normalized too`(text: String, expected: String) {
        #expect(ASCII.normalized(Array(text.utf8), to: .lf) == Array(expected.utf8))
    }
}
