#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII_Decimal_Machine
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `ASCII.Decimal.Machine.unsigned(_:) builds its parser`() {
            Self.record("ASCII.Decimal.Machine.unsigned(_:)", expected: 35) {
                Benchmark.consume(ASCII.Decimal.Machine.unsigned(UInt.self))
            }
        }

        @Test
        func `ASCII.Decimal.Machine.signed(_:) builds its parser`() {
            Self.record("ASCII.Decimal.Machine.signed(_:)", expected: 62) {
                Benchmark.consume(ASCII.Decimal.Machine.signed(Int.self))
            }
        }
    }
#endif
