import ASCII_Grammar
import ASCII_Parser_Test_Support
import Testing

#if Serializer
    private struct Letter: ASCII.Serializable {
        static func serialize<Buffer: RangeReplaceableCollection>(
            _ letter: borrowing Letter,
            into buffer: inout Buffer
        ) where Buffer.Element == ASCII.Code {
            buffer.append(ASCII.Code(0x68))
        }
    }
#endif

@Suite struct `ASCII.Laws Tests` {
    #if Parser
        @Test(arguments: ["0", "42", "-7", "", "x"])
        func `a number is read from its bytes whatever holds them`(text: String) {
            #expect(ASCII.Laws.slices(Int.self, [Byte](utf8: text)))
        }

        @Test(arguments: [0, -0.0, 1.5, -2.25, 1e300, .infinity, .nan] as [Double])
        func `a value reads back from its description`(value: Double) {
            #expect(ASCII.Laws.rereads(value))
        }
    #endif

    #if Serializer
        @Test func `serializing appends to what the buffer holds`() {
            #expect(ASCII.Laws.appends(Letter()))
        }
    #endif
}
