#if Parser
    public import Byte
    public import Cursor

    extension Swift.UInt64: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.UInt64> { .init() }
    }
#endif
