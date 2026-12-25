#if Parser
    public import Byte
    public import Cursor

    extension Swift.Int32: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.Int32> { .init() }
    }
#endif
