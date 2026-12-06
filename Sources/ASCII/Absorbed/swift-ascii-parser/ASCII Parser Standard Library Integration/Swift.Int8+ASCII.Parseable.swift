#if Parser
    public import Byte
    public import Cursor

    extension Swift.Int8: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.Int8> { .init() }
    }
#endif
