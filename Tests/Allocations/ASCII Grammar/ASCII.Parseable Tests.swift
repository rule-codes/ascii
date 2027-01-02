#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII_Grammar
    import Benchmark
    import Byte
    import Testing

    extension Allocations {
        struct Length: ASCII.Parseable {
            let count: Int

            init<Bytes: Swift::Collection>(ascii bytes: Bytes) where Bytes.Element == Byte { count = bytes.count }
        }

        @Test
        func `ASCII.Parseable.init(ascii:) of text gives the bytes without a copy`() {
            Self.record("ASCII.Parseable.init(ascii:)", expected: 0) {
                Benchmark.consume(Length(ascii: "a text that is too long to be held in the value").count)
            }
        }
    }
#endif
