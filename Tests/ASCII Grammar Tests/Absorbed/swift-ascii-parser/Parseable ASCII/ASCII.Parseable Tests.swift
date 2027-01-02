#if Parser
    import ASCII_Grammar
    import Byte
    import Testing

    @Suite
    struct `ASCII.Parseable Tests` {
        enum Failure: Swift::Error { case notMark }

        struct Mark: ASCII.Parseable, Equatable {
            let bytes: [Byte]

            init<Bytes: Swift::Collection>(ascii bytes: Bytes) throws(Failure) where Bytes.Element == Byte {
                guard bytes.allSatisfy({ $0.bitPattern < 0x80 }) else { throw .notMark }
                self.bytes = [Byte](bytes)
            }
        }

        struct Own: ASCII.Parseable {
            let isOwn: Bool

            init<Bytes: Swift::Collection>(ascii bytes: Bytes) where Bytes.Element == Byte { isOwn = false }

            init(ascii text: some StringProtocol, strictly: Bool = false) { isOwn = true }
        }

        @Test
        func `text gives the same value as its bytes`() throws {
            #expect(try Mark(ascii: "ab") == Mark(ascii: [Byte](utf8: "ab")))
            #expect(try Mark(ascii: "xaby".dropFirst().dropLast()) == Mark(ascii: [Byte](utf8: "ab")))
            #expect(try Mark(ascii: "").bytes.isEmpty)
            #expect(try Int(ascii: "42") == 42)
        }

        @Test
        func `the type itself refuses text that is not ASCII, with its own error`() {
            #expect(throws: Failure.notMark) { try Mark(ascii: "é") }
        }

        @Test
        func `an initializer that a type has for text wins`() {
            #expect(Own(ascii: "a").isOwn)
            #expect(Own(ascii: "a".dropLast()).isOwn)
        }

        @Test
        func `UInt8 keeps the standard library's reading of one character`() throws {
            #expect(UInt8(ascii: "5") == 0x35)
            #expect(try UInt8(ascii: "5" as String) == 5)
        }
    }
#endif
