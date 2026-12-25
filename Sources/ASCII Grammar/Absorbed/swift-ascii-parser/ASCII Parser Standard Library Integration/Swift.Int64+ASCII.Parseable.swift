#if Parser
    public import Byte
    public import Cursor

    extension Swift.Int64: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.Int64> { .init() }
    }
#endif
