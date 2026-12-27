import ASCII_Grammar
import Testing

@Suite
struct `Cursor.Protocol where Element is Byte, Failure is Never Tests` {
    @Test
    func `A cursor reads the upcoming code without consuming it and advances past it`() {
        var input = [Byte](utf8: "#a")[...]
        let first = input.upcoming()
        #expect(first == .numberSign)
        #expect(input.count == 2)
        let mismatch = input.advance(past: .a)
        #expect(!mismatch)
        let match = input.advance(past: .numberSign)
        #expect(match)
        let second = input.upcoming()
        #expect(second == .a)
    }

    @Test
    func `A non-ASCII byte has no upcoming code`() {
        var input = [Byte](bitPatterns: [0xC3, 0xA9])[...]
        #expect(input.upcoming() == nil)
        #expect(input.count == 2)
    }

    @Test
    func `A cursor at its end has no upcoming code and does not advance`() {
        var input = [Byte]()[...]
        #expect(input.upcoming() == nil)
        let match = input.advance(past: .nul)
        #expect(!match)
    }
}
